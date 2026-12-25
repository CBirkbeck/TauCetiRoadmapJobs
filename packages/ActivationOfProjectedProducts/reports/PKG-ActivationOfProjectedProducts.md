# PKG-ActivationOfProjectedProducts

The accepted design, written out as the package: `packages/ActivationOfProjectedProducts/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, like every part of the family on the board), `sources.toml` (the `cited_for` list of OAI26lib now gives the README's section ids), `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty, so the package writes no supplier addition and removes no entry.

## Headline theorems

None is statable at the pins. Mathlib and Tau Ceti at the pins have number fields, filters, convex functions and permutations. Neither has scenes, configurations or costs over a scene, reels, stations, labs, kits, the flow of the setup of a kit, or tests as multisets of exact and probe reads, and every headline is a statement about prices of a kit. `Suggested.lean` therefore states nothing. Its module docstring names each headline and the carriers it lacks (precedents: ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartVII).

| Headline | README | Outcome |
| --- | --- | --- |
| Neutrality of the extended increment: for sound c ⊆ d, w > 0, z ≥ −w and T scoped in c, inc_d = inc_c | 2.5(b) | not statable: needs costs over a scene, reels, labs, kits, the flow of a kit's setup, tests, environments and charts |
| Convergence of bills to the test value, which bounds them below at every clock | 3.7(b) | not statable: additionally needs traces, the filters fast(n) on the kit's horizon, bills and test values |
| Savings exist (the gap is nonnegative, nondecreasing and bounded along rays); a step on a ready pair keeps B a foot | 4.10(b), (d) | not statable: additionally needs feet, gaps, savings, steps |
| Entropy at a foot: the calculus, invariance under disjoint sums, roster entropy ent_c(f)·D/Z | 4.11(a)–(c), 4.15(e), 5.13(b) | not statable: additionally needs liveness, appending, disjoint sums, seats, batches, rosters |
| Deep results owned for every kit: mixing convexity and the stitch inequality, cold scaling and cold limit, chart price as rig price, isomorphic reels, identity of rig prices; simultaneous steps | 2.3(a), (c), (d), 4.10(a), 5.12(c), 5.13, 4.15(d) | not statable: reels, labs and kits are missing (named in the docstring) |

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout: exit 0, no messages, **0 `sorry` warnings** (the file has no declaration). The file has two imports, `Mathlib.NumberTheory.NumberField.Basic` and `Mathlib.Order.Filter.AtTopBot.Basic`; the gate refuses a file with no import. The file declares nothing, so the `#check @name` comparison has nothing to compare. A scratch `#check` file elaborated every Mathlib name the README backticks: `tendsto_atTop_ciSup`, `Filter.limUnder`, `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.Eventually`, `Filter.Tendsto`, `Equiv.Perm`, `Equiv.Perm.exists_extending_pair`, `ConvexOn`, `ConvexOn.continuousOn` (it carries `[FiniteDimensional ℝ E]`, which ℝ satisfies), `ConvexOn.slope_mono_adjacent` and `Finset`. All exist at the pin with the hypotheses the README states.

Gate scans run read-only with the worker's own Python: process residue [] (README and Lean), private paths [], README identifiers missing from the Lean [], Lean text hits all empty, Lean imports []. The README has no `gap:` token and no "must provide", and none of the never-cite names occurs in it.

## Dependency check

    depcheck: 131 roadmaps, 630 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. ActivationOfProjectedProducts is in the merge order right after PressureLawsAndTaggedPacketsPartIV, its last supplier.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against 85186981ea72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the package README: no cross-roadmap citation and no Lean name found nowhere.

## Notes of the accepting review, applied

- **C01** (the Conventions said other roadmaps cite §1–§14): the numbering bullet now says that the target statement numbers the sections §1–§14, that other roadmaps cite them by the ids used here, and that the table gives the correspondence. The opening sentence of Downstream consumers now says that other roadmaps cite the sections by the ids used here. At the heads of APP V, SFP III, SFP IV, SAR II and SAR IV every citation has the form "ActivationOfProjectedProducts §4.10(d)".
- **C02** (only the additive clauses are cases of 4.15): both places are now narrowed. The note after the 4.9 route names the additive clauses of 4.9(d), the whole of 4.10(e) and the two equalities of 4.11(d). It also says that the clause on feet and validity at every mode concerns one trace, and that the liveness clause of 4.11(d), stated for every s, keeps its own route. 4.15(f) now reads "the additive clauses of 4.9(d), the whole of 4.10(e) and the two equalities of 4.11(d)". I checked that 4.10(e) is entirely a case: with σ = pad^m(start(s)) ready for (0, C), the charge is charge_τ + p_σ(C@0) = charge_τ + 0, the saving is gain_τ + 0, and step_τ(A, B) ⊕ pad^(m+1)(start(s)) = step_τ(A, B) + s.
- **C03** (an out-of-date manifest note on LX/Enlarge.lean): the manifest received here no longer has that clause; nothing to change.
- **N01**: 3.8 is added to the `*Needs:*` line of 4.15 and to the Layer 4 Dependencies paragraph. This creates no cycle (section check above).
- **N02**: the 2.4 Locators line names LX/Price.lean for Chart.q.
- **Licence question for the humans** (the plan's proposed Lean names are openai/math declaration names): `Suggested.lean` declares nothing, so no name of this roadmap repeats a library name. `plan.json` is an input of this lane and keeps its names.

## Other corrections in the package

- **2.3(d) on any type.** The design defined stitching inside "Let c be a context …", but 2.4(c) and 3.6(ii) apply it to tests on Ω, the symbol space of the environment. 2.3(d) now defines stitched tests and their closure laws for tests on any type Ω, with pull-backs along any map Ω′ → Ω. The stitch inequality stays for Ω = c.Ω. Scope and ownership says "stitched tests on any type with their closure laws". The statements are unchanged; their stated generality now matches their use.
- **fast(0)** is now said to be the top filter ⊤ on clocks, in which a property holds eventually exactly when it holds for every clock. The design's "the filter of all clocks" could be misread, and the gloss "for all later coordinates" requires ⊤.
- **Statuses as filed.** 2.3: "(a), (c) T2; (b), (d) T1 given (a) and (c), the route of (b) using (a) alone" (the design had "(b) T1 given (a)"). 4.10: "(a) T2; (b)–(e) T1, the bound in the route of (b) using (a)" (the design had "(b) given (a)"). The convention now reads "'T1 given X' says that the route is complete once the clauses X, of status T2, are granted", so both forms are true.
- **Summary and Downstream consumers follow the consumers as they stand.** ActivationOfProjectedProductsPartIII uses no section of this roadmap, so the Summary no longer says that all of Parts II–V read their signals here: Part II states the activation inequality in the letter supply, and Parts IV and V read their signals in it. The neighbours sentence names APP II, IV and V, SFP Parts III and IV and the SAR parts. The consumer list is in the present tense, and each entry lists the sections the consumer cites at its head or in its board design: APP V §§1.1–5.13 as listed; SFP III 1.1, 1.2, 2.3(d), 2.5, 3.6–3.8, 4.9–4.11, 5.12, 5.13(c); SFP IV 1.1, 2.3(d), 3.6–3.8, 4.9–4.11, 5.12, 5.13; SFP II names 1.1(a); SAR II, III and IV as listed. The word "planned" is gone. SimultaneousFeasibilityOfPrices (the base) is no longer said to use 2.3(d), because its design states stitching itself (next section).

## Duplication sweep and ownership

Searched by object, on main, at the heads of the open roadmap pull requests (`roadmaps grep`, the 133 sibling roadmaps of the scratch list) and in the board packages of the family. The objects searched were: s-mixtures and the mixing convexity of a kit, cold scaling, stitched tests, the extended increment, the iterated filters fast(n), traces and bills, entropy at a foot, disjoint sums of traces, isomorphic reels, the rig of a context and its prices. Mathlib and Tau Ceti at the pins have none of the kit objects. Tau Ceti has no Reel, Kit, Lab, Flow, Trace or Station.

- **No removal.** No statement of this roadmap is stated by Mathlib, Tau Ceti, a roadmap on main or an earlier roadmap.
- **Stitching of tests, a second statement in later roadmaps.** SimultaneousFeasibilityOfPricesPartII (open pull request, ORDER 606) states "Stitching of tests" as its 0.21, "belongs in SimultaneousFeasibilityOfPrices, Layer 1". It is the same definition on any type, with Y any test, and closure laws (a)–(f). The board design of SimultaneousFeasibilityOfPrices (ORDER 551) claims the definition as its 1.21 and says that this roadmap cites it there. Both come after this roadmap (ORDER 550), and an earlier roadmap cannot cite a later one, so the object is owned here (2.3(d)), now explicitly on any type. SimultaneousFeasibilityOfPricesPartIII and PartIV already cite ActivationOfProjectedProducts §2.3(d). The repair belongs to those two roadmaps (cite 2.3(d), or state only what goes beyond it, such as Y with probe reads); this lane changes nothing outside its folder. For the humans.
- Disjoint sums of traces: SimultaneousFeasibilityOfPricesPartIII's scope names this roadmap's §4.15 as their owner and uses start traces only.
- PressureLawsAndTaggedPacketsPartIV §4.12 ("Every interface for the setup of a kit") restates neither the cold scaling nor the cold limit for every kit. Its §2.3(b) gives Probing for a kit with an estate only, as Scope and ownership says.

Ownership against open work was checked against the sibling heads listed and the board packages. Notions moved down from later roadmaps: none. What the README could not support: nothing.

## Supplier citations checked at the heads

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (#7656) | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (#8410) | yes | costs over (S, K), flavours, fees |
| 1.1, 1.2, 3.6, 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (#8422) | yes | clocks, horizon (tick-fixed, finer than atTop), reels, rolls (cold price under 0 is 0), ready reels, stations (e = H(id)), labs with law convex, setup of a kit; API "the desk of a ready reel" = identity of slopes |
| 1.2, 2.3 | PressureLawsAndTaggedPackets §§1.6, 1.7 | yes | yes | reads, tests, Can, ≤; flows, Q_c, ent_c, reveals, e(x) |
| 2.3, 2.4, 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready, convex, aligned, size |
| 2.3 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Probing; its last two clauses are the cold limit and the cold scaling |
| 2.3, 4.10 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 | yes | yes | sites, core; configurations, record(p, f), goodness |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) flow laws for every kit; (b) Probing only with an estate |
| 2.4, 3.8, 4.10, 5.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (o) order; (a) mono and reveals; (c) shift invariance; (d) second clause (Lipschitz, 3.8(f)) and third clause (2.4(e)), checked with x = D(b − a) and x = D(d − u) |

## Adversarial pass

The values come from `scratch/tools/pass.py` (pure Python) or were computed by hand, as noted. The one-desk model is Q(s, reads of id at depths d_i) = max(max_i d_i − s, 0)·e, the form PressureLawsAndTaggedPacketsPartIV §1.1(b) gives for injective maps.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i) names with one argument | two names of levels 0 and 1, both constant | the constant map is the argument of the constant name at every level; equal arguments, different levels | "same level" needed and present; a first name needs f nonconstant | none |
| 1.1(ii) at c = ∅ | f constant | any two points agree on ∅, so f uses ∅ exactly when constant; a level-0 constant name | true | none |
| 1.1(iii), res clause | a ∈ u, arg_a uses u | pad_a = sym_a uses {a} ⊆ u, so res_k(arg_a, pad_a) uses u | true | none |
| 1.2(i) a nonempty sound chart has a root | chart of declarations only, a of least level n + 1 | arg_a uses c ∩ {level ≤ n} = ∅, so it is constant, which legality forbids | true | none |
| 1.2(i) disjointness | sound c, d with disjoint root sets | c ∩ d is sound (each a ∈ c ∩ d has arg_a using c and d, hence c ∩ d) and has no root, so it is empty | true | none |
| 1.2 Check, finite use is not support | illegal a (constant name, level 0), #Pad_k = 2 | two points differing only at a give different pads, so every chart pad_a uses contains a; no sound chart contains a | pad_a supported nowhere | none |
| 1.2(iii) | arg_a supported on s through c₀, a legal | c₀ ∪ {a} sound and within s; every sound c ⊇ c₀ ∪ {a} contains a | true | none |
| 2.3(a)/(b) | x∗T, y∗T, ((1 − s)x + sy)∗T, read at depth t | depths xt, yt, ((1 − s)x + sy)t = (1 − s)(xt) + s(yt): an s-mixture; starts x·b, y·b likewise | true | none |
| 2.3(c) cold scaling, w ≥ 0 | one desk, e = log 2, b = 0, d = 1, w = −1 | Q(cold, 0, exact(−1)) = 0, while w·Q(cold, 0, exact(1)) = −0.693147 | w ≥ 0 needed and present | none |
| 2.3(d) stitch inequality | one desk, 20000 random (d, e, a, b) ∈ [−3, 3]⁴, exact(d + e) from exact(d), exact(e) | violations of Q(a + b, d + e) ≤ Q(a, d) + Q(b, e): 0 | true | definition stated on any type Ω |
| 2.3(d) closure (a + b)∗T | a = 1, b = −1 and a = 1, b = 0 | read (t, ℓ, f): depth (a + b)t = at + bt with exact(bt, f) ≤ b∗solid(T): gives T@0 from T and (−1)∗solid(T), and T from T and solid(T)@0 (3.7(b)) | true for all reals a, b | "for all reals a, b" written |
| 2.3 Check, convexity in one depth | d ∈ {−2, −1, 0, 0.5, 1, 2}, s ∈ {¼, ½, ¾} | max(d, 0)·ent convex: 0 violations | true | none |
| 2.4(e) | one desk, 20000 random u ≤ d, T empty or one read | violations: 0 | true | none |
| 2.4(f) | u = 0, d = 1, z = 3, r = e = log 2 | hypothesis 0 + 0.693147 ≤ 0.693147; conclusion φ(3) = 2.079442 = 3r; 20000 random cases: 0 violations; with r = 2e the hypothesis 1.386294 ≤ 0.693147 fails | true; u < d needed for the slope | none |
| 2.4(g) ready identity | 20000 random u ≤ s, T; Check u = 1, d = 0, e = log 2 | 0 violations; without u ≤ d the formula gives −0.693147 against the true 0 | true | none |
| 2.4 Check, units | D = 2, Z = 4, slope log 2 | rate 0.346574; the variant e·Z/D gives 1.386294 | true | none |
| 2.4(h) | c ⊆ d, Y = 0 on d ∖ c; {p} with (g) | q_(d∖c)(v, u, 0) = 0; q_c(T) + (b − u)e(p) | true | none |
| 2.5(a) | sound c | lead reads: exact(−w, sym_r) uses {r}; exact(z, res_a) uses c (arg_a uses c and a ∈ c, 1.1(iii)) | scoped | none |
| 2.5(b) neutrality, Check | {r}, T = 0, w = 1, e = log 2; one declaration at z = −w | inc_{r} = w·e − w·e = 0; a tax of 2w·e gives −0.693147; at z = −w the tax is w·e(a), and 2.4(f) at z = d uses the hypothesis | true; w > 0 needed for u = −2w < −w in 2.4(f) | none |
| 3.6(a) horizon finer than fast(n) | induction: horizon = tick(horizon) | Y ∈ fast(n + 1) gives atTop-most d with cons(d, ·)⁻¹Y ∈ fast(n) ⊆ horizon; atTop ⊆ slow, so Y ∈ tick(horizon) | true; fast(0) = ⊤ needed | fast(0) said to be ⊤ |
| 3.6 Check, order of scales | fast(2) | w = 3: every z ≥ 9 satisfies z ≥ w²; the reverse needs w ≥ z² for all large z: false | true | none |
| 3.6(ii) | linearity of the offsets and of the prolog depths | −2w(κ + y) = −2w(κ) − 2w(y); tax (z + 2w)·e additive; frozen depth (κ(j) + y(j))t; credit(cold) = 0 | true | none |
| 3.7(b) convergence | F = bill(T, ·), eventually ≥ −1 − β and eventually ≤ F(y) + ε for each y | inf F ≤ liminf F ≤ limsup F ≤ inf F; liminf ≥ −1 − β, so F → inf F and F ≥ inf F at every clock | true | none |
| 3.7(d) homogeneity, Check | start(s), rates log 2 and log 3, d = 3 | p(roots(s, 3)) = 5.375278 = 3·1.791759 | true | none |
| 3.8(a) last clause | Bid(v, T, x), A appendable to B, B ≤ T | B + T and T are each ≤ the other; Discount(B + A + T, B + T, y) passes to T + A versus T | true | none |
| 3.8(f) Lipschitz | PressureLawsAndTaggedPacketsPartIV §1.1(d), second clause, u = exact(Da, f∘emb_c), x = D(b − a) ≥ 0 | Q(t + exact(Db)) ≤ Q(t + exact(Da)) + D(b − a)·ent; divided by Z: fee (b − a)·e_c(f) ≤ (b − a)x | true | none |
| 3.8(f) "q(T + A) ≤ q(T + B) + x for all T" gives appending | T replaced by T + B | q(T + B + A) ≤ q(T + B + B) + x = q(T + B) + x (B + B and B are each ≤ the other) | true | none |
| 4.9(b) | w ≥ 0 and w ≥ −min t | inc_R(s) = q(v, −w, T) + Σ(−w + 2w)e − wΣe = q(v, −w, T); bill = q_R(s)(v, t, T) + Σ t(r)e(r), constant along far | true | none |
| 4.9 Check, 0 is no foot | start(s), Σe = log 2, w = 10 | bill of 0: −6.931472, which tends to −∞ | true; s = ∅ gives Σe = 0, and then 0 = roots(∅, 0) is a foot, consistent | none |
| 4.9 Check, knowledge versus appending | start({r}), e(r) > 0 | value of exact(0, sym_r) + exact(1, sym_r) = q_R(1, exact(0)) + e(r) = e(r) > 0, so a bid of 0 is impossible | true | none |
| 4.9(a) criterion | F = drop the first m coordinates (start(s) under τ) | the padding lemma m times gives Tendsto F fast(m + 2) fast(2); w_start(Fκ) = κ(m) = w_τ(κ); lead ≤ lead + frozen | true | none |
| 4.10(b) monotone gap | 0 ≤ a, t ≥ 0 | gap((a + t)∗A) ≥ (a + t)p − q(a∗A) − t·p = gap(a∗A); start(s), A = roots(s, 1): gap = t·Σe − t·Σe = 0 | true | none |
| 4.10(c) | step at cons(s, κ) | frozen = s∗A + frozen_τ(κ); w = κ(m); fee = fee_τ + s·charge; credit = earned + bonus | true | none |
| 4.10(d), B a foot of the step | cold, and finite v | cold: p(s∗order) − s·p(order) = 0 for s ≥ 0; v: −gap(s∗order) + gain → 0; then the iterated limit of 3.6(a) | true | none |
| 4.10(d) publication | τ = start(∅), illegal a, A = exact(1, pad_a), B = 0 | A is not based on ∅, so it is no foot and the hypothesis fails; with readiness, exact(e, f) ≤ s∗exact(d, f) for s ≥ max(0, e/d), which needs d > 0 | true as stated | none |
| 4.10(e) | σ = pad^m(start(s)) ready for (0, C) | charge_τ + p_σ(C@0) = charge_τ + 0; gain_τ + 0; step = step_τ ⊕ pad^(m+1)(start(s)) = step_τ + s | a whole case of 4.15(d) | C02 wording |
| 4.11(a) | d = 0 and d = 2 | d∗(A@0 + exact(1, f)) = A@0 + exact(d, f); p(A@0) = 0 at d = 0; 2·H at d = 2 | true for d ≥ 0 | none |
| 4.11(c) H(B, f) ≤ H(A, f) | B a foot known from A | p(B@0 + e1 f) ≤ p(A@0 + B@0 + e1 f) ≤ p(A@0 + e1 f) (B@0 appended at fee 0); start(s): every foot known from roots(s, 0) dominates it, so H is equal there | true | none |
| 4.11 Check | start(s), rates log 2, log 3 | H(sym_r) = e(r); tuple log 6 = 1.791759 = 0.693147 + 1.098612 | subadditivity sharp | none |
| 4.11(d) | s meeting roots(τ) | τ + s extends τ (F = id, same prolog) and start(s) (s ⊆ roots(τ + s)) for every s; τ ⊕ pad^m(start(s)) is undefined | liveness clause holds; not a case of 4.15 | C02 wording |
| 4.15(a) padding | cons(d, κ) | frozen d∗0 + frozen_τ(κ), fee d·0 + fee_τ(κ); {P∘rest} ∈ fast(n + 1) iff {P} ∈ fast(n) | true | none |
| 4.15(b), Check | τ = start({r}), σ = start({r′}), c = d = {r, r′}, w = 1, e = log 2, e′ = log 3 | inc = 0.693147; left −1.098612; right −0.405465 | the hypothesis on the roots of c and d is needed and present | none |
| 4.15(c)–(e) | feet A + B, C + D; s∗order | order(A + C, B + D) = order(A, B) + order(C, D); gaps add at every s; H_(τ⊕σ)(A + C, f) = H_τ(A, f) + p_σ(C@0) = H_τ(A, f) | true | 3.8 added to Needs (N01) |
| 5.12(a), Check | S₃ on one colour, π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)(ω)(c, 1) = 2 = act_ρ(act_π ω)(c, 1); act_π(act_ρ ω)(c, 1) = 0 | right action confirmed | none |
| 5.12(d) | x, y injective, avoiding s, matching colours | x ⊔ id_s and y ⊔ id_s are injective on I ⊔ s; `Equiv.Perm.exists_extending_pair` needs a finite source: I and s finite | true | none |
| 5.12 Check, colours | x₁ = (c, 0), y₁ = (c′, 0), c ≠ c′ | a permutation keeps colours | no π exists; the hypothesis is needed | none |
| 5.13(b), Check | one desk, f = id | ent(id)·D/Z = e(d)·D/Z = rate(d); at D = 2, Z = 4, e = log 2: 0.346574 | agrees with 2.4 and 4.11 | none |
| Summary headlines | each against its section | Neutrality = 2.5(b), Convergence = 3.7(b), Savings = 4.10(b), (d), Entropy = 4.11(a)–(c), 4.15(e), 5.13(b): same hypotheses | true | Summary sentence on Parts III–V |

## Additions

The plan declares no gaps, and the package found no missing supplier statement: `additions.json` is `{"additions": []}` and `additions/` is not created.

## Sources

No source was fetched: the README cites OAI26TSF and OAI26lib by the locators the design already gives, and both are certified in the manifest. `sources.toml`: the `cited_for` of OAI26lib now lists the README sections (1.1–5.13 and 4.15) instead of the filed numbers 1–13. These two texts of one collection are the only entries of `## References`. Every statement of the letter supply is new with them: the environments, charts, chart prices, the extended increment, traces, test values, the order calculus, steps, entropy at a foot, seats and rosters, and the facts on kits. The classical inputs are cited to Mathlib (continuity of convex functions, monotone slopes, monotone convergence, extension of injections to a permutation). The recession inequality (ConvexAnalysisAndDuality §2.4) and the Shannon-entropy facts (EntropyAndSourceCoding §1.1) are compared only. No suspicious passage was met in the texts read.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation (in "Statement or topic") | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded; filed citations follow to the ids the suppliers have at their heads (PL Part I §§1(a), 2, 5(a) → PressureLawsAndTaggedPackets §§1.1, 1.6–1.8, 2.2; PL-II §§2–3 → PressureLawsAndTaggedPacketsPartII §§1.1–1.3; PL-IV §§1, 2, 3(a) → PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 2.3(a)); the meaning of "T1 given X" reworded so that the filed statuses stay true |
| §1 | 1.1 | reworded ((ii) "level 0 when c is empty", (iii) the hypothesis a ∈ u of the res clause written out) |
| §2 | 1.2 | reworded; the identity of slopes in (a): cited: PressureLawsAndTaggedPacketsPartIV §2.2 (API, "the desk of a ready reel": for a ready reel x, entropy e(x) and ent of f equal to H(f), the cold price under send(1, f)). It states the filed clause exactly; the filed T2 outline is the library's route to it |
| §3 | 2.3 | reworded: the definition of stitching and its closure laws are written for tests on any type Ω (the filed text uses them on Ω and on c.Ω); statuses as filed ((a), (c) T2; (b), (d) T1 given (a) and (c)) |
| §4 | 2.4 | same; the filed Check kept |
| §5 | 2.5 | same |
| §6 | 3.6 | same; fast(0) said to be the top filter ⊤ |
| §7 | 3.7 | same |
| §8 | 3.8 | same |
| §9 | 4.9 | same; a sentence after the route says which clauses are cases of 4.15 |
| §10 | 4.10 | corrected: F02 (of REV-DESIGN round 1; row of FIX-DESIGN~2). Filed (d): "if exact(d, f) ≤ A and d > 0, f is live at 0 after the step (it becomes public)". Now: "If τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live at 0 after the step (it becomes public)". Status as filed: (a) T2, (b)–(e) T1 |
| §11 | 4.11 | same; the filed Check kept; EntropyAndSourceCoding §1.1 a comparison |
| §12 | 5.12 | same ((c), the facts on isomorphic reels with the slope and height of a seat, T2) |
| §13 | 5.13 | same (identity T2, the rest T1 given it) |
| §14 | 5.14 | reworded: item 9 also names 4.15 |
| Why it matters (end goal) | Summary, first two sentences | the end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) and the chain through Parts II–V, in the README's words |

## Beyond the filed text

- Section 4.15 (padding and disjoint sums of traces), with the hypothesis on the roots of the charts in (b).
- The Checks (23, the two filed ones included), the numbering table, the conventions on chosen values and on the word "slope", the conventions with witnesses.
- Scope and ownership: the four kit facts owned here, stitching owned on any type, and the boundaries with SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIII and PressureLawsAndTaggedPacketsPartV.
- The consumer list as the consumers cite this roadmap.

## Doubts about the filed text

- The filed statuses of 2.3(b) ("T1 given (a) and (c)") and of 4.10(b) ("T1") are kept. The route of 2.3(b) uses only (a), and the bound in the route of 4.10(b) uses the T2 clause (a). Each status line says so in a clause, and the convention on "T1 given X" is worded so that both statements are true.
- No doubt on the mathematics: every Check agrees with the filed statements (table above).
