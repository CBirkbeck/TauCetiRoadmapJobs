# Design report: GlobalAndLocalRegistersPartIII

Design of the third part of GlobalAndLocalRegisters (triage verdict `part-ii`, base GlobalAndLocalRegisters). Deliverables: `packages/GlobalAndLocalRegistersPartIII/design/README.md`, `design/plan.json` and `sources.toml` (cited_for and locators updated to the README ids).

## What the design covers

Four layers and sixteen sections, numbered by the filed § as minor id (1.1–1.4, 2.5–2.8, 3.9–3.13, 4.14–4.16). The ids match what GlobalAndLocalRegistersPartV's design already cites (1.1–1.4, 2.5–2.8, 3.11, 3.13) and what Part IV's triage expects. The filed §17 is the closing section "Relation to the manuscript", items 1–8, as in Parts I and V.

- **Layer 1, reading in the residue, stages and rates.**
  - 1.1: score, reads, On, and the comparison, calculus, blend and sum rules.
  - 1.2: tokens, slots and sound stages.
  - 1.3: windows, Local at 1/M, On(window(c)).
  - 1.4: rates of slots and stages.
- **Layer 2, tapes, records and entropy.**
  - 2.5: the step bound at one table, reels and their fares, good reels.
  - 2.6: records.
  - 2.7: exact reads and their entropy h_ω.
  - 2.8: projections of contexts, marginals, subadditivity, and the new table-level clause 2.8(e).
- **Layer 3, variables, links and admissibility.**
  - 3.9: variables (the library's slab).
  - 3.10: the four stitchings.
  - 3.11: beds and ready beds.
  - 3.12: links, faces and admissible links.
  - 3.13: products and flat beds.
- **Layer 4, tests on beds and their prices.**
  - 4.14: tests on beds, gross values and prices.
  - 4.15: shifts, with the new clause 4.15(d).
  - 4.16: deleting an input and substitution, (a)–(e).

The plan has 16 targets, 44 Checks, no gaps and no supplier additions. `validate_plan` returns `[]`. The design-lane scans of the README (residue, LaTeX, PR numbers, private paths, layer ids, target ids) are empty, and `sources.validate_manifest` returns `[]`.

Conventions holds four things:
- the inequalities (S1)–(S3) with their proofs, as filed;
- the two rules for additive tests that the filed Notation derives, labelled (R1) and (R2) (GlobalAndLocalRegistersPartIV's triage looks for them in "Part III's Conventions");
- the supplier-numbering table;
- the conventions with witnesses and the homonyms.

The routes cite the labels (S1)–(S3) and (R1)–(R2). The *Needs:* lines list the supplier sections those labels rest on, because the section check reads "(S1)" on a Needs line as a section id "§S1".

## Library checks (OAI26lib at 25d68c0)

- **Files read.** All seventeen FQ/Press files were read in the sources cache (Reads, Context, Window, Rates, Fare, Record, Scan, Project, Marginal, Slab, Stitch, Bed, Sink, Mirror, Song, Tempo, Shear). So were EllipticRank/LEX/Stitch.lean (Test.Stitch.left, Test.Stitch.carry) and RankCircuits/Flow/Test.lean (Can, Determines).
- **No sorry, axiom or native_decide.** A grep for `sorry|axiom|native_decide|admit` finds 0 in each of the seventeen Press files. This bears out the filed status "closed term, no sorry/axiom/native_decide".
- **Clause-by-clause agreement.** Every filed clause agrees with its declaration, hypotheses included:
  - Record.same and Record.stitch take x and y at one mode v, and the README says "reels at the same mode v";
  - Scan.cool needs 0 ≤ a;
  - Slab.wall needs 0 ≤ d and B ≤ −H + d;
  - Slab.push needs max K B − d ≤ −H;
  - Song.tiny needs Tiny d and 0 ≤ d;
  - Song.triangle needs x Ready;
  - Song.restrict needs x and y Ready;
  - Song.augment and Song.dpi need a Sink;
  - Song.tern needs three Sinks and a Mirror.
- **Private lemmas.** span (2.5(a)), local_pair and local_many (2.8(e)) and give (4.15(a), second sentence) are private.
- **4.15(d).** It is the inequality that the proof of Song.tiny establishes before it rewrites res(d) = 0. It has no declaration of its own and is stated here.
- **(R2) holds for probe reads too.** Flow/Test.lean's `Can.determined` makes a test able to read any read (probe or exact) whose map it determines at the read's depth. PressureLawsAndTaggedPackets §1.6 says the same ("the reads that T determines at their own depth").

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (S1) M ≥ 2, moderate x has \|x\| < M, x/M tiny | x with \|x\| ≤ v(G)^n; Γ not moderate | Γ > v(G)^(n+k) ∀ standard k; \|x\|·v(G)^k < Γ ≤ M; k = 0 gives \|x\| < M; M ≥ Γ > v(G) ≥ 2 | holds | Γ ≤ M cited to GlobalAndLocalRegisters §2.5(b), which derives it from Γ^64 ≤ M |
| (S3) depth ≼ A ⇒ depth < J | depth = 2A, A = 1 | \|2A\| ≤ 2^1·A, so 2A ≼ A; A ≺ J gives J > 2A | holds | Check in 1.2 |
| (R1) t∘φ, t∘ψ ≤ S ⇒ t∘(φ ± ψ) ≤ S | φ = 0; ψ = g; S = t∘g | t∘(0 − g) ≤ t∘0 + t∘g ≤ t∘g; so t∘(−g) ≤ t∘g and back | holds | used for the twist-sign witness |
| (R2) u bounded by B, S determines k at B ⇒ u∘k ≤ S | probe read (d, ℓ, g∘k), d ≤ B | Can.determined applies to probes (Flow/Test.lean) | holds | proof says "exact or probe" |
| 1.1(b) comparison | p = false | 2.6(b) of GlobalAndLocalRegisters gives a Done world for every needed t, so On(false) fails | not vacuous | Check |
| 1.1(c) scaling | a = M (not moderate) | eval(M) = M, not moderate; res(M) = 0 (junk) | "constant a reads res a" fails without moderate a | Check (negative control) |
| 1.1(d) sums | I = two points, readers 1, 2 | sum reads 3 = res 1 + res 2; an average gives 3/2 | count, not average | Check |
| 1.2 sound stages | empty index type | cardinality 0, small, nothing to be awake | sound | Check |
| 1.2(b) active ⇒ good | depth J | J ≼ A contradicts A ≺ J | a good token of depth J is not active | Check |
| 1.3 windows | empty stage at a good world | the empty menu has Prices exactly at good worlds; slot list empty fits | On(window(empty)) via the empty-menu ticket | Check |
| 1.3 | a context with aux(a) | aux(a) ≠ key(t) | no window; not sound | Check |
| 1.4(a) 0 ≤ rate ≤ size | vol 0; Blanket at d = 0 | rate ∈ [0, res 0] = {0}; \|p(c, v, 0, 0)\| ≤ 0·M^20 = 0, so rate ≥ 0 at every world | lower bound holds without the window | Check (route keeps the filed LocalCore route) |
| 1.4(b) additivity | empty stage | empty residue sum = 0 | holds | Check |
| 2.5(a) step bound | a = 0; err = 0; a = −1 | \|fare(step 0)\| ≤ 0 (zero law); exact identity; fare(step −1) ∈ [−r − err, −r + err], ≤ 0 by Invariant since ex(−1, f) ≤ ex(0, f) | consistent | Checks; err < 0 makes Local unsatisfiable (zero law at a = 0), so no false instance |
| 2.5(b) | a = 1 at hot and cold v | fare = res(1)·rate(c) at both | holds | Check |
| 2.6(a) joint ticket | two good reels | 2 ≤ M by (S1); clamps ≤ M; product ≤ M^5 slots (1.3 for c ⊔ d); add(j) requested | holds | route written |
| 2.6(c) | y = step(d, v, 0); q = step(e, cold, 0) | records fare(x) + 0; a ≤ b + 0 | holds | Checks |
| 2.7 entropy at depth 1 | tap at depth 0 | reveals(0) determines all maps at depth 0, so scene(tap(f, cold, 0)) and scene(0) are each ≤ the other; fare 0 | depth-0 variant vanishes identically | Check (non-example) |
| 2.7(b) | f constant; f injective on single(s); a = −1 injective | h = 0; h(id) = rate(s); fare(tap(f, v, −1)) = res(max(−1, 0))·rate = 0 | holds | Checks |
| 2.7(b) gap | a = 0, b = 1 | 0 − 0 ≤ h − fare(tap(f, v, 1)), the cool bound at a = 1 | consistent | Check |
| 2.8(a) projections | split | e indexes the complement of range i; reindexing c → d ⊔ e | holds | — |
| 2.8(c) marginal | (a, b) ↦ y(b) on c ⊔ d | marginal along pr₂; h = h(y) | holds | Check |
| 2.8(d) subadditivity | empty family; y = z = x | h(x) ≤ 0, so h(x) = 0 (2.7(b)); h(x) ≤ 2h(x) | holds | filed Checks kept |
| 2.8(e) table level | y = z = x; empty s | ent ≤ 2ent gives ent ≥ 0; ent(constant) ≤ 0 + 0 | ent of a constant read = 0 under LocalCore alone | added clause (G4), Checks |
| 3.9 variables | ℤ/4 coded by two bits, starts s₁ (low), s₂ (high) | s₁ < s₂: pairs (1, 1), (0, 1) agree at depths ≥ s₂ (high bits 0), y − y′ = 0 vs 3 (high bit 0 vs 1); s₁ ≥ s₂: determined | additivity is a condition on starts | Check (non-example) |
| 3.9 vs GLR I namings | peel of the two-bit coding | peel(2) = (0, 1) ≠ peel(1) + peel(1) = (0, 0) | a variable's decoding need not be additive; a naming with starts is a variable | comparison paragraph |
| 3.10(a) | one slot, start −H < 0 | reveals has its only read at −H < H | ex(H, id) ≤ reveals fails | Check (negative control) |
| 3.10(b) | d = 0 | target = first scene; stitch with 0 (SFP §2.10(c)) | consistent | Check |
| 3.10(c) | B ≤ d − H | symbols of late(y, d) read at s_i + d ≥ d − H ≥ B, so (R2) gives t∘(0, code₂) ≤ S, and (R1) gives t∘(code₁, 0) ≤ S | holds | route written |
| 3.10(d) twist sign | ℤ/3, f = id, (1, 2) | b − f(a) = 1; other sign 2; entropies equal (negation bijective, 2.8(c)); t∘g and t∘(−g) each ≤ the other (R1) | sign immaterial to statements | witness in Conventions |
| 3.11 ready | late(x, Γ) | starts s + Γ not moderate | not ready | Check |
| 3.12(b) admissible | f = 0; bound by rate(x ⊔ y) | h(mix 0) = h(code_y) = rate(y) (code injective as peel∘code = id) | equality; the x ⊔ y variant admits every timely link | Checks (one non-example) |
| 3.12(c) composition | f∘g, g a face with projection g′ | mix(f∘g)(a, c) = mix(f)(g′ a, c) | marginal along g′ × id | route |
| 3.13 flat | empty product | one-point group, empty stage, h = 0 ≤ 0 = rate | flat | Check |
| 4.14(b) | t = 0; t ⊠ 0 | price 0; price(t∘fst) = price(t) + 0 | holds | Checks |
| 4.14(c) | gross(0) on late(x, d) | gross(0) + res(d)·rate(x) ≠ 0 | gross is not shift-invariant, price is | Check |
| 4.15(b) | t = 0, d moderate; −d | res(−d) = −res(d) | equality from two inequalities | route |
| 4.15(d) | zero-start ready x, u = ex(0, id), t = ex(1, id), d = 1 | gross(u) = res(0)·rate = 0, gross(t) = res(1)·rate = rate(x), gross(0) = fare(step(c, v, 0)) = 0; rate(x) ≤ 0 + rate(x) | sharp | added clause (G3), Check |
| 4.15(d) moderate hypothesis | same t, u, d = Γ | t ≤ ex(Γ, id) as 1 ≤ Γ; res(Γ) = 0 (junk) would give rate(x) ≤ 0 | false without moderate d when rate ≠ 0 | Check (negative control) |
| 4.15(c) | tiny d; t = u, d = 0 | res(d) = 0 by (S2) | (c) is (d) at tiny d | Check |
| 4.16(a) | t = 0; d = max(B + H, 0) | price(u) ≤ price(0 ⊠ u) = price(u); B ≤ d − H holds | equality; hypotheses of 3.10(c) met | Check |
| 4.16(b) | t = s ⊠ 0 | t∘ι₁ = s; price(s) ≤ price(s) + 0 | equality | Check |
| 4.16(c) | f = 0; d = max(max(K, B) + H, 0) | twist(0) = snd, both sides price(t); max(K, B) − d ≤ −H | equality; hypotheses of 3.10(d) met | Check |
| 4.16(d) | f = 0 | t∘0 and 0 each ≤ the other; 0 ≤ price(t) | holds | filed Check kept |
| 4.16(e) | g = k; g = 0 | f − k + k = f gives (d); g = 0 gives t∘(f + k); b∘s = t∘((f − g) − (0 − k)) recomputed: twist(id_(y⊔y))((k a, g a), (0, f a)) = (−k a, f a − g a), then twist(id_y) gives f a − g a + k a | holds | filed Check kept, G11 Check added; links renamed f, g, k |

Context checks (pass item 2):
- Every residue statement fixes z and ω in its section header ("Fix an eye ω"; "Let x be a bed and v a mode").
- The table-level 2.5(a) and 2.8(e) state their table, clock and context hypotheses (Local, LocalCore) in the statement.
- 3.9 and 3.10 hold for any family of alphabets and any ports, as the library's Slab does (no input, no eye).

Generality (pass item 3):
- 2.8(e) is stated for every table and context under LocalCore, as the library's private lemmas are.
- 4.15(d) is stated for every moderate d ≥ 0, with 4.15(c) its tiny case.
- No statement is narrowed below the library's.

Duplication (pass item 9):
- Neither pinned library has hyperreal, residue-price or stitching objects; the triage searched both and found none.
- Mathlib names used are `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean line 498), `AddCommGroup` (Mathlib/Algebra/Group/Defs.lean), `AddMonoidHom` (Mathlib/Algebra/Group/Hom/Defs.lean) and `Function.LeftInverse` (Lean core Init/Data/Function.lean, available with Mathlib).
- These were checked by grep at the pin. The brief gives no Lean command.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The manuscript's addition of arrows (a sum of admissible maps is admissible, OAI26TSF p. 284) is not planned. Its argument uses an independent copy and an equality under substitution that the price setting does not supply, and the library proves no counterpart. Relation item 8 and the 4.16 Check record what holds instead, the case g = 0 of 4.16(e).

## Gaps

None. No supplier addition is planned.

## Sources

Both sources are in `sources.toml` and the sources cache, and no text was missing:
- OAI26TSF, paper.pdf at 25d68c0;
- OAI26lib, keyed by FQ/Press/Shear.lean, with the other Press files and LEX/Stitch.lean read at the same commit.

No `needs-references.toml` was written. Page markers equal printed pages on pp. 277–284 (OAI26TSF line 13795 "…groups 277", line 13946 "280 …", line 14090 "…groups 283").

The locators were re-read in the manuscript:
- §10.2.1 (line 13827) p. 277;
- Definition 10.12 (line 13886) p. 278;
- the four laws (13889–13911) pp. 278–279, with the readiness rule (13907) p. 279;
- Definition 10.13 (13912) p. 279;
- Theorem 10.14 (13949) p. 280;
- Definitions 10.15 and 10.16 (14020, 14036) p. 281;
- §10.2.3 (14107–14123) p. 283;
- the addition of arrows and subadditivity (14160–14168) p. 284.

The eight differences of "Relation to the manuscript" were checked against these passages.

**Statements new with the source.** OAI26TSF and OAI26lib, the two texts of the source collection, are the only entries of `## References`. Every object and statement of Layers 1–4 is the collection's own: prices in the residue, stages, windows, reels, records, entropy of exact reads, variables, beds, admissible links, flat beds, and prices of tests on beds. None is a classical theorem. Written here and not in either text: the proofs of (S1)–(S3) and (R1)–(R2), and every Check. 2.8(e) is in the library only as private lemmas, and 4.15(d) only inside a proof. The Shannon facts named in the comparisons are attributed to EntropyAndSourceCoding §1.1, a roadmap on main that cites Polyanskiy–Wu, and to the EntropyAndSourceCoding section that PressureLawsAndTaggedPacketsPartV adds, cited by title; no statement rests on them.

## Supplier citations and checks

The suppliers are:
- GlobalAndLocalRegisters (#9167, head 53ac7d2), signed: Conventions, §§1.2(a), (d), 1.3(a)–(c), 2.5(b), 2.6(b)–(c), 3.9–3.10 (comparison) and 5.15 (scope);
- SimultaneousFeasibilityOfPrices (#8975, a3ca37f), signed: §§1.1(c)–(e), 1.2, 1.21(f), 1.3(a)–(d), 1.4(a), 1.5(a), 1.7(a)–(c), (g)–(h), 2.9(b)–(d), 2.10(a)–(d), (f), and 5.18–5.19 (comparison);
- ActivationOfProjectedProducts (#9034, ecc04ee), signed: §2.3(d);
- PressureLawsAndTaggedPackets (#7656, 4300cfd), signed: §1.6;
- PressureLawsAndTaggedPacketsPartIV (#8422, 9924448), signed: §1.1 with (e) and (o);
- the HLC parts, which are accepted board designs with no PR, so the bare form (`HyperfiniteLengthCategoriesPartII 2.6`) is used on Needs and Dependencies and § in prose:
  - HyperfiniteLengthCategories (submission fb1bb0e0c), 2.4–2.5, 3.6–3.8 and 4.9–4.12;
  - HyperfiniteLengthCategoriesPartII (18aea6d56), 1.1, 1.2, 2.6, 2.7, 3.8 and 4.10–4.12;
  - HyperfiniteLengthCategoriesPartV (ed0a68d3e), 1.1–1.4.

Every cited id was read at those heads and submissions.

- **Stitching.** SimultaneousFeasibilityOfPrices §1.21 and ActivationOfProjectedProducts §2.3(d) define the same relation, with the same generators, 0, sums and passage to smaller tests. The README uses SFP §1.21, the relation of LocalCore's stitch law, together with the filed APP §2.3(d) for the closure laws.
- **Comparisons only, never on a Needs line.** The comparisons are with:
  - EntropyAndSourceCoding §1.1 (main);
  - PressureLawsAndTaggedPacketsPartIV §1.1(e)–(f);
  - PressureLawsAndTaggedPacketsPartV §1.2(c) (#8425);
  - the section that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding, cited by title;
  - SimultaneousFeasibilityOfPrices §§5.18–5.19;
  - GlobalAndLocalRegisters §§3.9–3.10.
- **Rechecked filed specialisations.** I rechecked against the text of the PL-V addition (first statement H(X) + H(W + φ(Z)) ≤ H(X + Z) + H(W − φ(X)), and the second statement):
  - X := −Y, Z := f(X₀), W = 0 gives H(ψ f X₀) + H(Y) ≤ H(ψ Y) + H(Y − f X₀);
  - B = 0, X := −f(X₀) gives H(ψ(Y − f X₀)) + H(Y) ≤ H(ψ Y) + H(Y − f X₀);
  - the first step of the route, H(X) + H(P₂) ≤ H(X·P₁, P₂), at X := a(X), P = (b(Y), c(Y)), gives the shape of 4.16(a).

**Ownership against open pull requests** was checked with `roadmaps grep` on main and all open heads. The terms searched were FQ/Press, Press/Shear, admissible link, flat bed, deleting an input, price reader, rate reader and exact read. The only hits were GlobalAndLocalRegisters (#9167, "price reader", a supplier) and a homonym in KirbyCalculus (#7166). `roadmaps overlaps GlobalAndLocalRegistersPartIII` reports that no such roadmap is on main or in an open PR, and no `overlaps.md` was given. No declaration name of this roadmap is fully qualified with a readable roadmap's name; there is no Suggested.lean at the design stage.

**`roadmaps resolve` (leads).** It found three cross-roadmap citations nowhere: lines 24–26, HyperfiniteLengthCategories §§2.4…, HyperfiniteLengthCategoriesPartII §1.1 and HyperfiniteLengthCategoriesPartV §1.1, all in the Conventions table, in prose. These three are board-only accepted designs, in ORDER at 528, 526 and 531, and every id was read in their design READMEs at the board submissions above. No Lean name was found missing. Names outside TauCetiRoadmap were not checked by the tool; the Mathlib names were checked by grep (above).

## Dependency check

```
candidate: GlobalAndLocalRegistersPartIII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 791 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Suppliers in ORDER: PressureLawsAndTaggedPackets 62, HLC II 526, HLC 528, HLC V 531, PL IV 561, APP 562, SFP 563, GlobalAndLocalRegisters 623.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Probes.** I confirmed that the five open-PR suppliers are really read: on scratch copies, a bogus `SimultaneousFeasibilityOfPrices §9.99` and a bogus `GlobalAndLocalRegisters §9.98` were each reported UNRESOLVED ("not in the README").

One intermediate wording, "SimultaneousFeasibilityOfPrices tables, …" in the Summary, made the reader take the name as a source key and drop every SFP citation silently, because "tables" is a locator word. The Summary now reads "SimultaneousFeasibilityOfPrices supplies tables, …". A scan of every CamelCase name of the README against the content repository's NET_LOCATOR pattern finds no other such occurrence.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (family, headline, parts, layers) | Summary; Scope and ownership; Downstream consumers | reworded. The forward pointers to Part II §§14, 16, Part IV §10(b)–(c) and Part V §16(d) are named without ids, and Part I §15(d) is GlobalAndLocalRegisters §5.15. |
| What the statuses mean | Conventions, Sources and statuses | reworded; statuses kept (definitions, T1) |
| Owned elsewhere and not restated | Conventions (supplier table, standing data, tests and stitching); Exact supplier contracts | reworded. Citations translated to README ids: Part I → GlobalAndLocalRegisters §§1.2, 1.3, 2.5, 2.6 and Conventions; HLC I/II/V → their k.n ids; SFP I → 1.1–1.7, 2.9, 2.10; ACT I §3(d) → ActivationOfProjectedProducts §2.3(d); PL I §2(a) → PressureLawsAndTaggedPackets §1.6; PL IV Notation and §1 → PressureLawsAndTaggedPacketsPartIV §1.1. |
| Notation and conventions | Conventions (standing data, modes, names, words with other meanings) | reworded |
| Notation: the two rules for additive tests | Conventions, (R1) and (R2) | reworded (labels added); proofs as filed |
| (S1)–(S3) | Conventions | same statements. The proof of (S1) cites GlobalAndLocalRegisters §2.5(b) for Γ ≤ M, which is the filed Γ ≤ Γ^64 ≤ M. |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded; filed Check kept |
| §6 | 2.6 | reworded; (c) says "reels at the same mode v" (the library's hypothesis, implicit in the filed text) |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded; filed comparison and Check kept; (e) added (G4) |
| §9 | 3.9 | reworded; the group written A_x (A is the depth budget) |
| §10 | 3.10 | reworded; the rules left and carry kept in the route |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 4.14 | reworded |
| §15 | 4.15 | reworded; (d) added (G3) |
| §16 | 4.16 | reworded: the links of (e) are written f, g, k, since h is the entropy. Filed Checks and comparison kept; the PL-V addition is cited by title. |
| §17 | Relation to the manuscript, items 1–8 | reworded; item 8 adds the case g = 0 of 4.16(e) |
| Why it matters (end goal) | Summary, first paragraph | reworded: the three end goals, reached through GlobalAndLocalRegistersPartIV and GlobalAndLocalRegistersPartV |
| Known sources | References; sources.toml | reworded: printed numbers and pages instead of main.tex lines (G9); declaration names instead of file line ranges |

No filed citation was refused by the dependency check or the section check.

## Beyond the filed text

- 2.8(e), subadditivity at one table under LocalCore (triage G4; the library's private local_pair and local_many).
- 4.15(d), the moderate-shift bound (triage G3; the library's proof of Song.tiny).
- Stated clauses that are proof steps in the filed text: the windows "Then Local(p_w, c, 1/M)" and the legality sentence of 2.8(d) in plot form.
- Conventions:
  - the supplier-numbering table;
  - the identity of the stitching relations of SimultaneousFeasibilityOfPrices §1.21 and ActivationOfProjectedProducts §2.3(d);
  - the witnesses (the twist sign on ℤ/3, the shift direction, entropy at depth 1, ι₁ and res(−d));
  - the homonyms: window, reel, good, clear, play, H, h, and those of the triage.
- Checks added:
  - 1.1: On(false), the moderate factor, count vs. average;
  - 1.2: the empty stage, the budget;
  - 1.3: the empty stage, auxiliary slots;
  - 1.4: volume 0, the empty stage, no window for the lower bound;
  - 2.5: the sign of a, hot and cold steps;
  - 2.6: all three Checks;
  - 2.7: all five Checks;
  - 2.8: the unread factor;
  - 3.9: two digits of ℤ/4, the identity coding;
  - 3.10: the clamp, d = 0;
  - 3.11: late by Γ, rates;
  - 3.12: the zero link with equality, the bound by the target's rate;
  - 3.13: the empty product, faces;
  - 4.14: both Checks;
  - 4.15: sharpness, the moderate hypothesis, the tiny case;
  - 4.16: (b), (c) at f = 0, and (e) at g = 0 (G11).
- Comparisons added from the triage (G5): SimultaneousFeasibilityOfPrices §5.18(b)–(c) (2.5, 2.8) and §5.19 (4.16), and GlobalAndLocalRegisters §3.9(b) (2.7) and §3.10 (3.9). The latter includes the remark that a naming with starts is a variable on a bundle's context, checked through the additivity of the bundle's symbol maps (SimultaneousFeasibilityOfPrices §1.4(b)).
- Downstream consumers: what Parts IV and V use, by this part's ids.

## Doubts about the filed text

None about the truth of a filed statement: every clause was checked against its declaration and recomputed in the pass above.

Two readings were fixed without changing a statement:
- in §6(c), x and y are at one mode, as the library's Record.same and Record.stitch take them;
- in §8(a), "contexts over one slot type" is read as contexts over one family of alphabets (SimultaneousFeasibilityOfPrices §1.1(c)), as the library's Ctx.Project is.

## Notes for other jobs

- **ActivationOfProjectedProducts.** Its citer table does not list this part. This part cites §2.3(d), as the triage noted.
- **SimultaneousFeasibilityOfPrices.** §1.21 defines stitching for any second test and says that it belongs in ActivationOfProjectedProducts Layer 2, whose §2.3(d) now defines the same relation for any ports. The two definitions are one object in two roadmaps. That is for those two roadmaps to settle; this part cites both, consistently.
- **GlobalAndLocalRegistersPartIV.** Its design should cite this part by the ids above (3.9–3.13, 4.14–4.16), and (R1)–(R2) as "the Conventions of GlobalAndLocalRegistersPartIII".
