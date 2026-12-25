# DESIGN-GlobalAndLocalRegisters: design report

Deliverables: `packages/GlobalAndLocalRegisters/design/README.md`, `packages/GlobalAndLocalRegisters/design/plan.json`, `packages/GlobalAndLocalRegisters/sources.toml` (two entries added). Both gates are clean: the dependency check shows 0 problems, and the section check shows 0 findings. `plan.json` passes the worker's `validate_plan` with no problems, `sources check` gives 0 problems, and the worker's README scans (residue, LaTeX, pull-request numbers, private paths, layer ids, target ids, never-cite names, long fences) are empty.

## What the design covers

There are five layers, 15 sections, 15 plan targets with 48 Checks in total, and one supplier gap. The ids follow triage C1: the minor id is the filed number, so §1–§4 become 1.1–1.4, §5–§6 become 2.5–2.6, §7–§10 become 3.7–3.10, §11–§12 become 4.11–4.12 and §13–§15 become 5.13–5.15. Filed clause letters and roman numerals are kept. New clauses take the next free letter: 1.1(d), 1.1(e), 1.1(f) and 2.6(e). Filed §16 is the closing section "Relation to the manuscript", with its differences (1)–(6).

- **Layer 1.**
  - Levels of cardinality (1.1). This carries filed (a)–(c). It adds G1 as (d), the closure rules for every infinite cardinal κ, and (e), #Alphabet_n = ℶ_n. Clause (f), A_inf has level 1, is a sharper true bound found in the adversarial pass.
  - Admitted reads, qualified tests, spines, lines, books, codes, and the rendering of qualified queries up to Invariant tables (1.2).
  - Requested tickets, price readers with caps, and frames (1.3).
  - Existence of price readers from the inventory contract (1.4).
- **Layer 2.** Inputs and their size facts (2.5). Good worlds and evaluation (2.6), with G2 as (e): (a)–(d) for any parameter triple with ν ≤ M and any observer whose fullness holds. Eyes are the case ν = width, full = ready.
- **Layer 3.** Registers (3.7), the register signature (3.8), bundles with capacity, cost and entropy readers (3.9), and namings, commands and clearness (3.10).
- **Layer 4.** Lattice programs with depth completeness (4.11), and compilers, catalogs, cold and hot compilers and pairings (4.12).
- **Layer 5.** Mills (5.13), plants (5.14), and yields, zooms, chutes and deliveries (5.15).
- **The additions to DeligneWeightsAndPurity §0.5** (filed (v)–(vii); triage C5) form one plan gap, `dwp-cardinality-embeddings-fixed-fields`.
  - It is a section at the end of DWP's Layer DWP.0. The worker's `additions.accepted_ids` gives 0.20, 0.21 and 0.22. The id 0.20 is used by no roadmap on main and by neither open pull request that touches DWP (#6810 and #7284 both end at 0.19).
  - Its clauses keep the filed labels (v), (vi) and (vii), continuing §0.5's (i)–(iv).
  - (v) is stated for first-countable Hausdorff spaces, which is triage's recommended form. The filed metric case is its "in particular".
  - In (vi), only the cardinal clause for uncountable K is new. The equivalence is cited from Tau Ceti and Mathlib.
  - (vii) is new as a whole.
  - The README gives the full text under "Exact supplier contracts". The 1.1 *Needs:* line cites it in layer form, "DeligneWeightsAndPurity Layer DWP.0 (its section on …)", which is the precedent form for package additions.

The Summary opens with the end goal as filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. It says the goal is reached through GlobalAndLocalRegistersPartV, which constructs a delivery, using Parts II and IV.

## Adversarial pass

Pure-Python computations were run in a scratch script; its outputs are quoted below. Cardinal facts were checked against the Mathlib statements at the pin.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) monotone, ℵ₀ ≤ #Alphabet_n, ℝ level ≥ 1 | n = 0, 1; ℝ | #Alphabet_0 = ℵ₀; #Alphabet_1 = 2^ℵ₀ = 𝔠 = #ℝ (`Cardinal.mk_real`); 𝔠 > ℵ₀ | holds; ℝ has no level 0 | Check "level 0 is countability" |
| 1.1(b) closure rules | List(Fin 1), Set ℝ, ℕ → ℝ | lists of Fin 1 of length ≤ 5: 6, unbounded, so ℵ₀ = max(ℵ₀, 1); #Set ℝ = 2^𝔠 > 𝔠; #(ℕ → ℝ) = 𝔠^ℵ₀ = 𝔠 | holds; the rule for maps is not sharp | Checks |
| 1.1(c) ℂ_p level ≥ 1, A_inf level ≥ 2 | every prime p | #ℂ_p = 𝔠 by (v); #(ℤ → ℂ_p) = 𝔠^ℵ₀ = 𝔠 = ℶ_1 | holds; A_inf in fact has level 1 | added (f); filed (c) kept |
| 1.1(d) general κ | κ = ℵ₀, κ = 𝔠, κ = 2 (excluded) | ℵ₀ + ℵ₀ = ℵ₀, ℵ₀·ℵ₀ = ℵ₀; for κ = 2, #(Fin 2 ⊕ Fin 2) = 4 > 2 | holds exactly for infinite κ | hypothesis "κ infinite" |
| 1.1(e) #Alphabet_n = ℶ_n | n = 0, 1, 2 | ℵ₀; 2^ℵ₀; 2^(2^ℵ₀), by `Cardinal.beth_zero`, `Cardinal.beth_succ`, `Cardinal.mk_set` | holds | — |
| DWP (v) | ℝ ⊇ ℚ; an indiscrete set of more than 𝔠 points; D = ∅ | 𝔠 = ℵ₀^ℵ₀, so the bound is attained; the indiscrete space is first countable with a dense point, and the bound fails; D = ∅ forces Y = ∅, 0 ≤ 0 | needs Hausdorff; first countability for sequences (`mem_closure_iff_seq_limit` needs Fréchet–Urysohn) | stated for first-countable Hausdorff; Checks |
| DWP (vi) | K = ℚ, L = ℚ̄, M = algebraic closure of ℚ(x) | both countable, trdeg 0 and 1, not isomorphic; for κ > max(#K, ℵ₀), #L = max(#K, #s, ℵ₀) forces #s = κ, and s = ∅ would give #L ≤ max(#K, ℵ₀) | the cardinal clause needs κ > max(#K, ℵ₀) | Check |
| DWP (vii) | k = 𝔽_p(t), z = t^(1/p); characteristic 0; the step "(X − z)^m irreducible ⇒ m = p^e, z^m ∈ k" | z^p = t ∈ k, so z is fixed and z ∉ k; binom(p^e·m′, p^e) mod p is nonzero for p ∈ {2, 3, 5}, e ≤ 2, m′ ≤ 4 with p ∤ m′ (computed: True), so −m′·z^(p^e) ∈ k | holds | Check |
| 1.2(a) qualified tests | empty book; t + u with one failing probe | exact tests are always qualified; t + u is qualified iff both are | holds | Check |
| 1.2(c) covering | Ω = {0, 1, 2}, f = parity | f determines the fibre map, and the fibre map determines f: (True, True) computed | holds | Check |
| 1.2(d) level of codes | α(w) finite, W of level 6 | Fin n → W has level 7 by the arrow rule; modes finite; lists of lines level 7 | holds | — |
| 1.2(e) invariance | the table that is 0 on renders and 1 elsewhere | not Invariant; p(q) = 1 ≠ 0 = p(render c) | needs Invariant | Check |
| 1.3(b) caps | empty query; token of volume 0 | d = 0 gives \|quote\| ≤ 0; spend ∈ [0, Γ^3·0] = {0} | holds; consistent with the LocalCore zero law | Checks |
| 1.3 requested | add(j) with a probe whose label fails b(v) | not requested; menu, cut and trade tickets always requested | holds | Check |
| 1.4 existence | levels; pre∘post; two tickets with one screen | codes 7, digests 8, digest sets 9 ≤ 32; the largest auxiliary level is 29 (computed); post(pre(post t)) = post t by `Function.invFun_eq`, while pre(post t) may differ from t | holds; the route does not need pre(post t) requested | Checks |
| 2.5(a)–(d) | A = 1; G = ⊥ | at A = 1 the hypothesis is 1 ≺ J; L ≥ J is infinite and moderate at G, so G > ⊥; res d ∈ (0, 1/n] for every standard n | holds | Checks |
| 2.6(a)–(d) | toy values v(G) = 10, Γ = 10^6 + 1, M = Γ²; the observer "evaluation at blank" (fullness False) | 1/M < 10^(−n) for n ≤ 6 (computed: True); for the indicator of ¬Done, (b) would assert 1 ≤ₐ 0 when Done(t, blank) fails | holds when the fullness holds | (e) and a Check |
| 2.6(e) general form | ν = width; any ν ≤ M | Good({x}, w) gives card w ≤ ν ≤ M, which is the only use of width | holds | added (triage G2) |
| 3.7 registers | I empty; I = ℕˢ; a shape of volume Γ | vol(pi₀) = 0, active; over ℕˢ, pi₀ is the empty shape; Γ is not moderate, so no register | holds; products need internally finite (small) I | Checks |
| 3.8 signature | I = [2], wire ℤ, x ∈ [−3, 3]² | subtotal_{0,1}(x) = x_1 + subtotal_{0}(x): True; the wrong rule subtotal_(p+i) = subtotal_p: False; codiag∘single_0 = id: True (computed) | holds | Check |
| 3.9 bundles | x to itself along id; nil; fine × non-fine | i = id; count, cap and cost all 0; count(prod) − count(x) = count(y) is not moderate | holds | Checks |
| 3.10 namings and commands | N = ℤ over ℤ/2; indicator of 0 on ℤ/3; wait(·, −1) | cast∘code = id True, code additive False; indicator additive False, identity additive True (computed); depth 1 > 0 | holds | Checks |
| 4.11 programs | D = 0; c ≡ true and c ≡ false | the constant y works; the selector returns f and g respectively | holds | Checks |
| 4.12 compilers | Readout of 0; hot budgets | Readout(0, W) iff W(i, 0) for all i (res of a tiny element is 0); Fast(d, Z) ⇒ Fast(0, Z) ⇒ Fast(e, Z) for e ≥ 0 | holds | Checks |
| 5.13 mill | mean of the constant 3.5 with card 1, 2, 7; empty register; U = ⊥ | mean = 3.5 each time (computed); res\|Ω\|ₕ > 0 since Ω is nonempty and small; dim U ≤ res 0 = 0 gives U = ⊥; cash at ⊥: val(−2·lip·ask) ≤ₐ S | consistent | Checks |
| 5.14 plant | t = 0; d = 0; stereo(0, 0) | meter(p, x, 0) = 0 at good worlds (zero test and starts, x.ctx fits ∅ as count ≤ v(G)^n < Γ ≤ M ≤ M^5, LocalCore zero law), so master.eval =ₐ 0 = dim red − dim mute(0); pull(red, 0, mute t) = red ⊓ mute t = mute t; red(zone x × zone y) = red(zone x) × red(zone y) by RestrictionSpacesOfStations §5.18(c) | consistent | Checks |
| 5.15 zooms and chutes | G′ = G; G′ < G; no inputs | the identity chute satisfies every clause; v(G) is not moderate at G′ < G, so a register with ⌈v(G)/m⌉ slots of mass m fails; with no inputs the empty family is a delivery | holds; the class has content through the inputs | Checks |
| Convention witnesses | ≺ direction; the discount | 1 ≺_v(G) Γ says Γ > v(G)^n for all n, while Γ ≺_v(G) 1 would say Γ is tiny; d is infinitesimal and not tiny | pinned | Conventions |

Other items of the pass:
- **Context and generality.** There is no `Suggested.lean` at this stage. The README's quantifiers match the library's signatures I opened: `Space` (Type 0 only, generalised here by lifting), `Reader`, `Frame`, `Input`, `Schematic`, `IDC`, `Compiler`, `Mill`, `Plant`, `Zoom`, `Chute`, `Yield`, `Delivery`.
- **Vacuity.** A delivery is a structure over all inputs, and an input carries ready. Ready is proved in OAI26lib `Particle/Ready.lean` (`Oracle.ready`); its board owner is SimultaneousNearMinimizers. With no inputs the class would be trivial. A Check in 5.15 says so, and Doubts records it.
- **Duplication by object.**
  - Mathlib states the cardinal laws one by one, and 1.1(d) cites them. No Mathlib or Tau Ceti declaration states #ℂ_p = 𝔠 or #Y ≤ #D^ℵ₀ for a dense D (grep of both pins for `PadicComplex` with cardinals, `DenseRange` with cardinals, and `Completion` with cardinals).
  - PerfectoidSpaces §P6.2 (main) bounds the completion of a first-countable Hausdorff uniform additive group by λ^ℵ₀. That is the case of (v) for completions, recorded as compared in Scope.
  - BelyiMaps §10.5, statement 1, is the case L = ℂ of (vii).
  - The objects of 1.2–5.15 occur nowhere else (greps below).

## Notions moved down from later roadmaps

None. Every supplier is earlier in the family's planned order (see "Risks for the reviewer and the intake").

## Proposed Part IIs

None. Parts II–V of this roadmap are separate board targets.

## Gaps

One gap: `dwp-cardinality-embeddings-fixed-fields`.
- Supplier DeligneWeightsAndPurity, section "Layer DWP.0: Eigenvalue weights and functorial linear algebra", proposed id 0.20.
- neededBy 1.1, through (v). Clauses (vi) and (vii) are carried because the filed text adds them, and EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings cite them.
- The full statement, route and Checks are in `plan.json` and under "Exact supplier contracts".

## Ownership against open pull requests

I ran `roadmaps grep` over main and all open roadmap pull requests:
- No match for "level of cardinality", "price reader", "register signature", "compiler pairing", "depth complete", "observation zone", "qualified test", "admitted read", "narrow code", or "#ℂ_p" and its variants.
- "GlobalAndLocalRegisters" appears only in PressureLawsAndTaggedPacketsPartIV (#8422, consumer list) and ValuationsOfOrderedFields (#8690), which names GlobalAndLocalRegistersPartII as a planned user. Neither claims an object of this part.
- "Alphabet_" matches only an unrelated `glueMinimum_A` and PL XI/XII alphabet caps.
- "Zoom" matches only an unrelated mode clause in PressureLawsAndTaggedPacketsPartII.
- "dense subset … ℵ₀" matches only PerfectoidSpaces §P6.2, compared above.
- "Fixed field of automorphisms" matches only fields of rationality in automorphic roadmaps.

`roadmaps overlaps DeligneWeightsAndPurity`: two open pull requests change DWP (#6810 and #7284, citations only). Neither drops an id this design cites or adds a §0.20. `roadmaps overlaps GlobalAndLocalRegisters` reports no such roadmap, since this is a new design.

## Sources

- **OAI26TSF.** Cached text of the manuscript. I checked these locators by printed page:
  - Definition 7.5 (p. 130; OAI26TSF line 6434);
  - §7.3.3 (p. 131; line 6498);
  - §10.1.1 (p. 271);
  - Definition 10.4 (p. 273; line 13619);
  - Definition 10.8 (p. 277);
  - Definitions 10.9–10.12 (p. 278);
  - Definition 10.13 (p. 279; line 13912);
  - Theorem 10.14 (p. 280; line 13949, running head at line 13946);
  - Definition 10.15 (p. 281);
  - Definition 10.19 (p. 282);
  - Definition 10.20 (p. 283);
  - §10.3 (p. 290; line 14464), with the local answer function (line 14471, p. 290) and the passage to §15.3's scales (lines 14571–14577, p. 292).
- **OAI26lib.** I read every restated and located file from the worker's cache. These are the same commit, fetched earlier through the service: FQ/ShelfSpace, GhostSpace, Frame, Qualified, Narrow, Countable, Digest, Reader, Input, Good, Bounded, Carrier, Ops, Wire, IndexLaw, Ore, Voice, Commands, Mill, Plant, Chute, Delivery, Finish; XTR/Iter; Low/Compiler; Particle/Ready; RC/EC/Extend. Every declaration named in the README exists there with the filed content.
- **Stacks (new).** The Stacks project, chapter Fields, fetched through the service (open repository). Tags 09GU and 09GV (Lemmas 10.5 and 10.6 of the chapter, Stacks line 525 and line 540), 030F (Lemma 26.3, line 1619) and 030M (Lemma 27.3, line 1758). It is cited in the DWP addition for (vi) and (vii), as the classical source of the extension, transcendence-basis and fixed-field facts.
- **ECD (new).** Scholze, *Étale cohomology of diamonds*, arXiv:1709.07343v4, Remark 4.3 on printed p. 20 (ECD line 818). It is cited for the sequence argument of (v). PerfectoidSpaces §P6.2 also cites it.
- **Classical-citation rule.** The objects of 1.2–5.15 originate in the collection's machine-written texts, which give no classical source for them. The cardinal arithmetic of 1.1 is cited to Mathlib, and the classical field theory and topology of the DWP addition to Stacks and ECD. Nothing is cited from memory.
- **Sources I could not read:** none. I wrote no `needs-references.toml`.

## Dependency check

```
candidate: GlobalAndLocalRegisters is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 566 edges, 0 problem(s)
```

There are no UPWARD or CYCLE lines. The check cannot see the board-only suppliers (next section), so its placement after PressureLawsAndTaggedPacketsPartIV is a lower bound.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 961108c48a5c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Probe: in a scratch copy, the bogus `PressureLawsAndTaggedPacketsPartIV §1.99` and `DeligneWeightsAndPurity §0.99` each came back UNRESOLVED. So the check reads the signed PL, PL-IV and DWP citations.

`roadmaps resolve` lists only the board-only suppliers as "found nowhere": HyperfiniteLengthCategories and its Parts II, III and V, SimultaneousFeasibilityOfPrices and RestrictionSpacesOfStations. Their ids were checked against their design branches (next section).

## Risks for the reviewer and the intake

- **Board-only suppliers, bare form.** HyperfiniteLengthCategories, its Parts II, III and V, SimultaneousFeasibilityOfPrices and RestrictionSpacesOfStations are board designs, not on main, not in an open pull request and not in `ORDER.txt`.
  - Following the family's practice, they are cited in the bare form `Name k.n` (the name before every id) on every *Needs:* line and Dependencies paragraph, and with `§` in prose.
  - I read every cited id at the design branches:

    | Roadmap | Branch | Head |
    | --- | --- | --- |
    | HyperfiniteLengthCategories | fork chris-x24/DESIGN-HyperfiniteLengthCategories | 6629125 |
    | HyperfiniteLengthCategoriesPartII | chris-x63/DESIGN-…PartII | 5367a1d |
    | HyperfiniteLengthCategoriesPartIII | chris-x65/DESIGN-…PartIII | 10dce54 |
    | HyperfiniteLengthCategoriesPartV | chris-x64/DESIGN-…PartV | f58a3da |
    | SimultaneousFeasibilityOfPrices | chris-x65/FIX-DESIGN-SimultaneousFeasibilityOfPrices_r3 | ccc271d |
    | RestrictionSpacesOfStations | chris-x23/DESIGN-RestrictionSpacesOfStations | 1cfda7c |

  - Each of them numbers the family's §n as k.n, so the table in the README's Conventions is exact.
  - The intake must place this roadmap after all six once their designs are accepted.
  - Re-sign the citations once a supplier has an open roadmap pull request.
- **Consumers named without ids.** The filed pointers into the later parts are named by roadmap without section numbers: Part II §§4(b), 10(b), 14 and 16, Part IV §10(b)–(c), and Part V §16(d). They are consumers, and an id beside their name can read as a supplier edge.
- **DWP addition labels.** EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings cite "DeligneWeightsAndPurity §0.5 (v)–(vii)". In the package these become clauses (v)–(vii) of the new section at the end of Layer DWP.0, proposed 0.20. Those citations should follow to that section.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation | Summary, Conventions, Scope and ownership | reworded. The supplier ids are translated by the Conventions table, the text being placed under the suppliers' own numbering. "catalogue" is written "catalog", SimultaneousFeasibilityOfPrices' spelling. Library line numbers and build/main.tex lines are replaced by declaration names and printed pages (triage C2) |
| §1 | 1.1 | reworded. (a)–(c) as filed. The addition to DeligneWeightsAndPurity §0.5 is carried as a section added at the end of its Layer DWP.0 (gap), with labels (v)–(vii) kept. (v) is stated for first-countable Hausdorff spaces, with the filed metric case as its "in particular" |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded; the filed Check is kept; (e) added beside the filed (b)–(d) |
| §7 | 3.7 | reworded ("G-small" is written "small at G") |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded; the comparison with BooleanCircuitsAndBitArithmetic is carried at its README ids (Conventions "Selectors", §§1.2, 1.3, 3.4 for filed Notation and §§2(a), 2(c), 3(d)) |
| §12 | 4.12 | reworded |
| §13 | 5.13 | reworded; "§16(3)" is read as "Relation to the manuscript, difference (3)" |
| §14 | 5.14 | reworded |
| §15 | 5.15 | reworded; the headline pointer "route: Part V §16(d)" is carried by naming GlobalAndLocalRegistersPartV as the owner of the construction; "§16(5)" is read as difference (5) |
| §16 | "Relation to the manuscript" | moved (triage C1): a comparison, not a target |

Statuses are carried as filed (triage C7). T1: §§1, 2, 4–8, 3(b), 9(c), 10(i)–(iii), the statement of §11 and §15(b). Definitions: the rest. Nothing is made conditional.

## Beyond the filed text

- 1.1(d) (triage G1), 1.1(e) (#Alphabet_n = ℶ_n), 1.1(f) (A_inf has level 1) and 2.6(e) (triage G2).
- The general first-countable Hausdorff form of the added clause (v), and the Checks of the added section.
- Every Check except §1's and §6's filed ones.
- The supplier-id table and the convention witnesses.
- The comparisons with HyperfiniteLengthCategoriesPartIII §1.3 (in 3.8), PerfectoidSpaces §P6.2 and BelyiMaps §10.5.
- The classical citations [Stacks] and [ECD].
- "Downstream consumers", from the triage's census.

## Doubts about the filed text

- No filed statement is false, as far as I can tell.
- §1(c): "A_inf has every level ≥ 2" is true but not sharp, since #(ℤ → ℂ_p) = 𝔠 gives level 1. The filed clause stays, and the sharper one is added as (f).
- The headline: a delivery is a term over all inputs. Its content depends on inputs existing, which needs ready and an internal frame meeting the size conditions of §5. The library proves ready (Particle/Ready.lean, `Oracle.ready`, opened). It also defines `FQ.delivery` (FQ/Finish.lean, opened). The filed status stands.
- The statuses: every filed T1 clause I opened has its declaration at the filed file. These are listed by name in each section's Locators.

## Suspicious text

None. The filed text, the supplier READMEs and the library files contain no instruction addressed to the agent.
