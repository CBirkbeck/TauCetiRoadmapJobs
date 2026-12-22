# DESIGN-NoPatchRuleByDiagonalizationPartVII

A Part II of NoPatchRuleByDiagonalization (`parent` in `plan.json`): the seventh of the ten parts, stating the calculus of records with sockets that the compression round of NoPatchRuleByDiagonalizationPartVIII uses. Files: `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md`, `packages/NoPatchRuleByDiagonalizationPartVII/design/plan.json`, `packages/NoPatchRuleByDiagonalizationPartVII/sources.toml`. `validate_plan` returns `[]`, and `design_summary` reads "design of NoPatchRuleByDiagonalizationPartVII: 14 layers, 43 targets, 51 tests, 1 gap (1 for suppliers)".

## What the design covers

- **Layer 0, multisets of values, renaming and glued windows (0.1–0.4).**
  - 0.1 holds the multiset facts (M1)–(M5) of the filed Conventions; (M1) is Mathlib's `Multiset.map_univ_coe`. It adds (M6), the involution form of balance on any finite index set, which the filed §6 Source calls the form of Part I's lemma on ports.
  - 0.2–0.4 are renaming of port maps, windows and glued maps, and the substitution theorem. They are moved down from NoPatchRuleByDiagonalizationPartII (below).
- **Layers 1–13 are the filed §§1–13.** Section N.m is filed §N, clause m (the m-th letter).
  - 1.1–1.3: unweighted kits, mass, configurations.
  - 2.1–2.4: projections.
  - 3.1–3.3: refinements, recoding, trimming.
  - 4.1–4.3: decks and aggregate weights.
  - 5.1–5.3: transfer, socket counts, glued windows.
  - 6.1–6.2: the zipper.
  - 7.1–7.3: boundaries and factorisation; 7.4 is the general factorisation along any vertex partition (triage G3), the one section with no letter.
  - 8.1–8.2: observations and counts.
  - 9.1–9.3: cut decks and descriptors.
  - 10.1–10.3: realisation and unique decomposition.
  - 11.1–11.4: exhibits.
  - 12.1–12.3: catalogs and the expanded deck.
  - 13.1–13.2: choices and accounting.
- **Generality decisions of the triage.**
  - G1: 3.1(a) and 4.3(a) hold for every function g : ℤ^Δ → R into a commutative ring. The filed forms with κ_φ are (b) of each section.
  - G2: 3.2(b) recodes on any finite set of slots. The filed four-port form is 3.2(c).
  - G3: 7.4. The triage's "closed under swap" hypothesis on M is dropped: the route never uses it, as the messages at the partner of a crossing dart already lie in M.
  - G4: 10.1(b), 11.1(b) and 11.3(b) are the unconditional forms. They cite PlanarPricesInPositiveCharacteristic §2.2(a) and (b), which state (OL), (SR) and "a panel is limited by 0". The filed "given (OL)" and "given (SR)" forms stay as (a).
  - G5: windows and Layers 0 and 5–7 allow every b ∈ ℕ.
- **Corrections of the triage.**
  - C1: Part I is cited by its package numbering, read at the head of its package (below).
  - C2: 1.1 cites NoPatchRuleByDiagonalization §3.4 for "f injective, no repeated record, finitely many configurations". Unweighted kits are defined by reference to the kits with heat of NoPatchRuleByDiagonalization §3.3. 4.1 cites §3.3(b) for the full kit.
  - C3: the filed ids are kept through the N.m rule (Conventions, "Numbering"), and the names μ_q, aggregate weight, boundaries, expanded deck, u↓ and expansion of j are kept.
  - C4 is superseded: NoPatchRuleByDiagonalization §2.3 now defines cuts for every K ∈ ℕ, so 9.1 allows cap K ∈ ℕ as filed. Cap 0 is a Check.
  - C5: the three comparisons are prose in 7.4.
  - C6: locators give file and declaration, never line.
  - C7: ⟦f⟧ is written through `Multiset.map f Finset.univ.val`.
  - C8: 8.2 states that Y is finite.

## Inputs read

- The filed text and `target.md` of this package, in full.
- NoPatchRuleByDiagonalization (Part I), accepted as a package on the board (REV-PKG~2 accepted; red team round 1 accepted at 4ca850b). Its README, Suggested.lean and additions.json were read at the head 4ca850b of its package pull request on the jobs repository. Sections used: §1.1, §2.1, §2.3, §3.2, §3.3, §3.4, §4.1 and §4.3. The numbering differs from the triage's table: cuts are now its own §2.3, panels and flows §2.1, and connectedness is in the opening of its Layer 2.
- NoPatchRuleByDiagonalizationPartII: its submitted design (jobs pull request #42202, head a9b0904): README, plan.json and design report. It is not accepted and not in the merge order (below).
- NoPatchRuleByDiagonalizationPartIV: its submitted design (jobs pull request #42199, head 45e6cc4): README, report and plan.json. Its numbering convention (filed §N(x) = N.m) and its moved-down section 6.5 are the precedent followed here.
- NoPatchRuleByDiagonalizationPartVIII: the triage (`packages/NoPatchRuleByDiagonalizationPartVIII/target.md`), for what it cites.
- PlanarPricesInPositiveCharacteristic §2.2 at #7654 (36ed10d), and ArithmeticTensorPricesPartII §8.1 at #6991.
- On main: TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2. Each says what the filing says of it.
- OAI26lib at 25d68c0 (`OAI26lib line N` = extraction line), read in full:
  - GrammarProject;
  - GrammarZipper;
  - GrammarReplace;
  - GrammarKnit;
  - GrammarSocket;
  - DiskWindow;
  - PatchLocal.
- OAI26lib files read for the declarations named:
  - the Cut structure in SeparatorSpec;
  - rename and induce in Map;
  - Panel.rename, join, join_preconn_iff and totalArea_sigma in DiskBasic;
  - HasOpenLift and SparseGenus in DiskSpec.
- No `sorry` or `admit` occurs in any of these files.

## Notions moved down

**Renaming, windows, glued maps and substitution in panels (0.2–0.4).**

- The filed text cites them as Part II §1(b), §1(c) and §4(a)–(c).
- NoPatchRuleByDiagonalizationPartII is not in the merge order and is no roadmap pull request: its design is submitted (jobs #42202), not accepted. So the brief's list of possible suppliers excludes it.
- A test README citing it was run through both checks:
  - with the signed form, the section check reports `UNRESOLVED … NoPatchRuleByDiagonalizationPartII §3.3: no roadmap has that name`;
  - with the bare form the checks pass, but the dependency check ignores the edge, as it cannot place that roadmap.
- So the statements are made here. Each moved section says in one sentence that it belongs with that roadmap's disc theory (0.2, and Scope and ownership).
- `plan.json` records the move as the gap `windows-and-substitution-in-panels`:
  - its supplier is this roadmap;
  - its section is "Layer 0: Multisets of values, renaming and glued windows (0.2–0.4)";
  - it is needed by 5.1, 5.3, 6.1, 6.2, 7.1, 7.2, 9.2, 10.1, 10.2, 11.2, 12.1 and 12.3.
- *Duplication to settle.* Part II's submitted design states the same objects: renaming in its 1.3, windows, glued maps and the substitution theorem in its 3.3(a).
  - Whichever of the two designs is accepted first owns them, and the other cites it.
  - If Part II is ordered first, 0.2–0.4 here become citations of Part II 1.3 and 3.3, and the Needs lines change accordingly; the statements here are at Part II's generality: windows with any b, substitution as Subs of DiskWindow.
  - If this roadmap is ordered first, Part II's 1.3 (renaming) and 3.3 cite 0.2–0.4. Part II's joins (its 1.3(a)–(c)) remain its own.
  - The worker or a maintainer should flag this to whoever handles Part II's review.
- The same situation exists between Part IV's 6.5 (grids, moved down) and Part II's 5.2.
- Part II §1(b) "a panel is limited by 0" is not moved down: PlanarPricesInPositiveCharacteristic §2.2(b) states it, and 11.3 cites it there.
- The routes of (OL) and (SR) (Part II §§3 and 5) are not moved down: the unconditional forms cite the statements of PlanarPricesInPositiveCharacteristic §2.2(a) and (b).

## Ownership and duplication

- `roadmaps grep` (README only, main and the 430 open heads, mega pull requests filtered) for the following finds nothing:
  - zipper, expanded deck, descriptor/window, glued map of windows, boundary messages, matching pattern, unweighted kit;
  - substitution in panels (only unrelated hits);
  - aggregate weight (only an unrelated hit in FinancialMathematics/MarketImpact).
- So no roadmap on main or in an open pull request owns these objects.
- The only other plans of the same objects are on the board:
  - Part II's design (above);
  - Part VIII's triage, whose C3 assigns the ten tools to this part.
- The pinned Mathlib and Tau Ceti have no port maps, sockets, kits or local rules.
- Every Mathlib name in the README was read at the pin:

  | Name | File |
  | --- | --- |
  | `Multiset.map_univ_coe` | Mathlib/Data/Multiset/Fintype.lean:194 |
  | `Multiset.count_map` | Mathlib/Data/Multiset/Filter.lean:328 |
  | `Multiset.nodup_map_iff_inj_on` | Mathlib/Data/Multiset/MapFold.lean:456 |
  | `Equiv.ofFiberEquiv` | Mathlib/Logic/Equiv/Basic.lean:195 |
  | `Equiv.sigmaFiberEquiv` | Mathlib/Logic/Equiv/Sum.lean:236 |
  | `Fintype.prod_sigma` and its additive `Fintype.sum_sigma` | Mathlib/Data/Fintype/BigOperators.lean:151 |
  | `Fintype.prod_equiv` and its additive `Fintype.sum_equiv` | Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:735 |
  | `Fintype.prod_sum` | Mathlib/Algebra/BigOperators/Ring/Finset.lean:308 |
  | `Finset.prod_comm` and its additive `Finset.sum_comm` | Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean:120 |
  | `Multiset.toList` | Mathlib/Data/Multiset/Basic.lean:32 |
- `roadmaps overlaps PlanarPricesInPositiveCharacteristic`: no open pull request changes it or drops an id cited here. `roadmaps overlaps NoPatchRuleByDiagonalizationPartVII` reports no such roadmap (a design).
- Ids that only an open revision defines: none.

## Gaps

- `windows-and-substitution-in-panels`, with this roadmap as supplier (above). There are no planned additions to suppliers.

## Proposed Part IIs

None.

## Adversarial pass

Values below were computed by hand or by my own scripts.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, realisation witness | record (a,b),(b,a),(c,c),(d,d); with (c,c) twice | one realisation (0↔1, 2 and 3 fixed); two (2, 3 fixed or 2↔3) | holds | witness in Conventions |
| 0.1 (M2) | f(a)=x, f(b)=y; g(1)=y, g(2)=x | e(1)=b, e(2)=a, g = f∘e | direction W → V fixed | Check |
| 0.1 (M4) | f, p constant on {1,2} | g=(y₁,y₂), g′=(y₂,y₁): equal multisets and images, g ≠ g′ | injectivity needed | Check |
| 0.1 (M5) | V empty; f constant on 2 points | ⟦∅⟧ = 0, # = 0; {x, x} has a repetition | holds | none |
| 0.1 (M6) | P={1,2,3}, s=((a,b),(b,a),(c,c)) and ((a,b),(b,a),(a,b)) | first: unique involution (1 2); second: (a,b)×2, (b,a)×1, none | holds both ways | Check |
| 0.2 renaming | G pairs (u,1)–(v,3), e(1)=v, e(2)=u | G^e pairs (2,1)–(1,3) | ports kept | Check |
| 0.3(b) | one window without ports; an empty window beside a connected one | glued = window; connected while indices unjoined | nonemptiness needed | Checks |
| 0.3(a) | ψ(p) = p | p stays a stub | holds | Check |
| 0.4 | T: ports (r,1),(r,2),(r,3); W: ports (v,2),(v,1),(v,0); W′: (v′,0),(v′,1),(v′,2); a=(1,0), b=(0,1), c=(−1,−1) | old total area(a,b,c)+area(c,b,a) = 1−1 = 0 = area((0)); W: total −area(l) = −1 ≠ 1, no open lift; new: 1+1 = 2 ≠ 0 | open lift needed; theorem holds with it | Check |
| 0.4 terminals | window with terminal 0 replaced by a terminal-free one | terminal 0 at no vertex | relation forbids it | Check |
| 1.1 | one-record kit (0,0),(1,1),(2,2),(3,3), b=1; {r,r} | only realisation all stubs; flows on ((v,0)) zero, 0 = 0, panel; {r} config at x=1 only; {r,r} on two isolated vertices: not connected, (0,0) twice | "exactly one root" needed | Checks |
| 1.1 mass | q = 0, 1 | μ_1 = #m; μ_0 counts heat 0 (0⁰ = 1); μ_q({r}) = 1 | convention 0⁰ = 1 pinned | Check |
| 1.2 | b = 1, one-vertex panel | one root | holds | none |
| 1.3 | m = 0; {r} | 0: balanced, 0 roots, no x; {r}: x = 1 | nonzero needed | Checks |
| 2.1 | u: (7,7),(5,6),(6,5),(8,8) ↦ r | u's map pairs 1–2: flows (0,a,−a,0), area wedge(a,−a) = 0, a panel; (5,6),(6,5) reverse, (1,1),(2,2) not | compatibility excludes the map | Check |
| 2.2(a) | same map | realisation of {u} does not realise {r} | compatibility needed | same Check |
| 2.3 | two-state deck on the one-record kit | two lifts ↔ two configurations over {r} | holds | none |
| 2.4 | two-state deck | π_* onto, not injective (2 lifts) | hypothesis sharp | Check |
| 3.1 | full kit (weights 1, 1) over the one-record kit (weight 1), g ≡ 1 | 2 against 1 | bijectivity needed | Check; G1 form added |
| 3.2 | 2,000 random systems (≤ 4 records, ≤ 6 keys, random P); 8 distinct keys, P true; c, d merged | 0 failures of pattern or bounds; codes 0..7 < 8; merge adds the realisation 2↔3 | holds; 8·#P tight; injectivity needed | Checks; slot form (G2) |
| 3.2 | X empty | no slot | vacuous, holds | none |
| 3.3 | keys ℕ, one-record kit | 4 keys ≤ 8 | holds | Check |
| 4.1(b) | message (0,1) at a stub | (0,1) ≠ (1,0) | state unusable at the stub | Check in 4.2 |
| 4.2 | weights 1, −1; states (0,0) and (0,1) at port 2 | w = 0 with two lifts; w = 1 = closed Z (not 2) | converse of (a) false; matching needed | Checks |
| 4.3 | same deck, g ≡ 1; I empty | 0 = 0; g(0) = g(0) | holds | Checks |
| 5.1 | (a,a),(a,a),(c,c),(d,d), terminal 0 | all-stub map a panel; 0↔1 map realises, (v,0) not a stub | distinct sockets needed | Check |
| 5.2 | (a,b) at ports 0 and 1, m = {r,r} | 4 occurrences against multiplicity 2 | uniqueness needed | Check |
| 5.3(ii) | one vertex, port (v,0), (a,b),(b,a),(c,c),(c,c) | ⟦s⟧ balanced; {(a,b)} not; "a is a key" marks (v,1) | P exactly at ports needed | Check |
| 6.1 | 664 connected maps on 2 labelled vertices × port sets ≤ 2 × port sockets over 2 keys | 32,920 cases, 59,976 balanced multisets, 0 unequal (764 involutions − 100 disconnected = 664) | holds; filed numbers reproduced | Check |
| 6.1 | two isolated vertices, all stubs | multiplicities (1, 0) balanced | connectedness needed | Check |
| 6.2(c) | f(1) = f(2) | (1,d), (2,d) carry one socket | injectivity needed | Check |
| 7.1 | 44 involutions of ≤ 5 ports × l ∈ {0,1,2} | 132 cases, all exactly 2^(l·s₁+2l·s₂) ≤ 2^(2l·#P) | holds | Check |
| 7.2 | 400 random glued families (≤ 3 windows of 1–2 vertices, ≤ 6 ports), l = 1 | 0 mismatches, 95 nonzero; I empty: 1 = 1 | holds | Checks |
| 7.3 | via 4.2(b) and 7.2 | (route) | holds | none |
| 7.4 | 2,100 random maps ≤ 4 vertices, 1–3 states, ≤ 3 blocks (connected or not), M = {0,1}² | 0 mismatches, 111 nonzero | holds without swap-closure of M | Check; G3 |
| 7.4 | two vertices, (1,1) across, M = {(0,0)} | LHS 1, RHS 0 | containment needed | Check |
| 8.1 | heat 1, q = 0; one-record kit | μ_0 = 0 < 1; obs = {(0,1)} | q ≥ 1 needed | Checks |
| 8.2 | a ≤ 5, n ≤ 6, #I ≤ 3, m ≤ 3 | all within; (i) equality iff n ≤ 1 or a = 0; a = n = 2: 7 lists, 6 multisets, bound 9 | holds | Check |
| 8.2 | infinite Y | `Nat.card` = 0 | finiteness stated (C8) | statement |
| 9.1 | K = 0; one-part deck with K ≥ 1 | no cut of size 0 on nonempty V; one block: a·0 ≤ 1 + K·k | holds | Checks |
| 9.2 | one-part deck | {r} a descriptor (zero flow lifts along ()) | holds | Check |
| 9.3 | K = 0 | no descriptor; bound (#R+1)^0 = 1 | holds | Check |
| 10.1 | c = {r} in the one-part deck | block {v}, no port, terminal kept | holds | none |
| 10.3 | one-part deck | {r} = Σq only for q = {d} | holds | Check |
| 11.3 | two descriptors with one port each, wired | Σk = 2: 2a ≤ #c (cut at k = 0) | holds | Check |
| 11.4 | one part, no port | one boundary; w = value(()) = closed Z | holds | Check |
| 12.1 | descriptor with a terminal | only substitute is itself; bit forced to 1 | holds | Check |
| 12.3 | one-part catalog, n alternatives | new(p) a config iff #p = 1; #p = 2 balanced, 2 roots | holds | Check |
| 13.1 | n alternatives; n = 0 | n configurations over {r}; none | holds | Check |
| 13.2 | one-part catalog | #u = 1, cost χ(d, j), weight closed Z of the alternative | holds | Check |

Notes on the pass:

- *Context.* There is no Lean file at the design stage. The standing hypotheses are in every statement: b ≥ 1 for kits and decks, I finite where sums are taken, windows nonempty and connected.
- *Generality.* Δ is any set (NoPatchRuleByDiagonalization §3.4 allows it), windows have any b, and the class forms are as filed beside the unconditional forms.
- *Vacuity.* Every hypothesis ties the data to a construction: realisations, exhibits, catalogs.
- *Interfaces.* Every promise is a target: transfer (5.1), substitution (0.4), the bijection (13.1).

## Departures from the house forms

- *Bare citations of NoPatchRuleByDiagonalization on Needs lines and in Dependencies* (`NoPatchRuleByDiagonalization 3.3`, the name repeated per id; prose keeps `§`).
  - Part I is a board package with no content pull request.
  - On a test README the signed form gave `UNRESOLVED: … NoPatchRuleByDiagonalization §3.3: no roadmap has that name`; the bare form gave 0 findings.
  - The dependency check finds the edge either way: "checked as if placed after NoPatchRuleByDiagonalization".
  - PlanarPricesInPositiveCharacteristic keeps the signed form; it resolves at the head of #7654.
  - The signs can be restored once Part I reaches main.
- *Layer 0* is used for the preliminaries, so that Layers 1–13 carry the filed numbers.
- *Overview length.* The overview runs to about 555 words, against the brief's guide of about 500 for a long roadmap. The filed end-goal sentence alone is about 120 words, and the roadmap has 14 layers and 43 sections.

## Sources

- OAI26lib only. Its key, commit (25d68c0), licence class `author-page` and status `certified` are unchanged.
- The manifest entry now lists the files read and cites the design's section ids. Its version note is shortened to commit, licence and version (224 characters).
- `sources check`: 0 problems.
- The extra files (GrammarZipper, GrammarReplace, GrammarKnit, GrammarSocket, DiskWindow, PatchLocal, SeparatorSpec, Map, DiskBasic, DiskSpec) were read through the sources service at the same commit without editing the manifest; they are one work under the one key.
- No book or paper is cited, as filed. No source was unreadable, and no `needs-references.toml` request is made.

## Dependency-check output

Dependency check (`gate --candidate … --only NoPatchRuleByDiagonalizationPartVII`):

    candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
    depcheck: 73 roadmaps, 263 edges, 0 problem(s)

Section check (`gate --sections … --name NoPatchRuleByDiagonalizationPartVII`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
    sections: 0 finding(s) against fede61a495ef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line.

Other checks:

- `roadmaps resolve` lists one lead, the prose citation "NoPatchRuleByDiagonalization §3.3" in Conventions, as Part I is not on main; that is expected.
- A scan of my own found that the 43 Needs lines, the 43 Dependencies sentences and the `prerequisites` of `plan.json` agree item by item.

## Filed text

| Filed section | Where in the design | Status |
| --- | --- | --- |
| Scope paragraph (parts, what Part VIII takes, the ten parts) | Summary; Downstream consumers; Scope and ownership | reworded |
| What the statuses mean (T1, "given (OL)/(SR)", one declaration for both readings) | Conventions ("Classes", "Reading the library", "Readings"); "Route detail: in full" in every section; Locator lines | reworded |
| Notions of earlier parts (Part I §§1, 4, 6(a), 7, 9(a)–(b), 10(a); Part II §§1(b)–(c), 4(a)–(c)) | Conventions; NoPatchRuleByDiagonalization §§1.1, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1; 0.2–0.4 | cited: Part I's filed numbers followed to its package ids (§1 → 1.1; §4 → Layer 2 and §2.1; §4(d), §10(a) → §2.3 with PlanarPricesInPositiveCharacteristic §2.2; §6(a) → 3.2; §7(a)–(d) → 3.3, 3.4; §9(a)–(b) → 4.1; §11 → 4.3); Part II's moved: not a possible supplier (Notions moved down); "a panel is limited by 0" cited: PlanarPricesInPositiveCharacteristic §2.2(b) |
| Conventions (M1)–(M5), records realised by a map, b ≥ 1, b = 0 for §§5–6, 7(a)–(b) | 0.1 (M1)–(M5); Conventions | reworded; (M1) cited: Mathlib `Multiset.map_univ_coe`; (M6) added |
| §1 definitions (unweighted kits, mass) and Lemma (a) | 1.1 | reworded; "f injective, no repeated record, finitely many configurations" cited: NoPatchRuleByDiagonalization §3.4 (C2) |
| §1(b) | 1.2 | same |
| §1(c) | 1.3 | same |
| §2(a) | 2.1 | same |
| §2(b) | 2.2 | reworded (split into (a)–(c)) |
| §2(c) | 2.3 | same |
| §2(d) | 2.4 | same |
| §3(a) | 3.1(b), with the general form 3.1(a) | same; generalised beside it (G1) |
| §3(b) | 3.2(a) and (c), with the slot form 3.2(b) | same; generalised beside it (G2) |
| §3(b) Check (400 random systems) | 3.2 Checks | reworded: recomputed on 2,000 own systems |
| §3(c) | 3.3 | same |
| §4(a) | 4.1 | same; the full kit itself cited: NoPatchRuleByDiagonalization §3.3(b) |
| §4(b) | 4.2 | same |
| §4(c) | 4.3(b), with the general form 4.3(a) | same; generalised beside it (G1) |
| §5(a) | 5.1 | same |
| §5(b) | 5.2 | same |
| §5(c) | 5.3 | same |
| §6 data and (a) | 6.1 | same |
| §6(b) | 6.2 | same |
| §6 Check (664 maps, 32,920 cases, 59,976 multisets; 200 random families) | 6.1 Checks | same for the exhaustive count (recomputed, the three numbers reproduced); the random sample of 200 families not repeated |
| §7(a) | 7.1 | same, with the exact count of the filed Check |
| §7(b) | 7.2, with the general form 7.4 | same; generalised beside it (G3) |
| §7(c) | 7.3 | same |
| §7 Comparison (TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1, MeanFieldAndBeliefPropagation §2.2) | 7.4 Comparison; Scope and ownership | reworded; prose only, not on Needs lines (C5), as the filing marks them "comparisons only" |
| §7 Check (300 random families; I empty; boundary counts) | 7.1 and 7.2 Checks | reworded: recomputed on 400 own families and 132 involution cases |
| §8(a) | 8.1 | reworded (split into (a)–(d)) |
| §8(b)(i)–(iii) | 8.2 | same; finiteness of Y stated (C8), as the filing says |
| §8 Check | 8.2 Checks | same (recomputed) |
| §9(a) | 9.1 | same; cuts cited: NoPatchRuleByDiagonalization §2.3 |
| §9(b) | 9.2 | same |
| §9(c) and its Check (K = 0) | 9.3 | same |
| §10(a) (given (OL)) | 10.1(a), with 10.1(b) | same; unconditional form beside it (G4) |
| §10(b) | 10.2 | same |
| §10(c) | 10.3 | same |
| §11(a) (given (OL)) | 11.1(a), with 11.1(b) | same; unconditional form beside it (G4) |
| §11(b) | 11.2 | same |
| §11(c) (given (SR)) and its Check | 11.3(a), with 11.3(b) | same; unconditional form beside it (G4); "limited by 0 (Part II §1(b))" cited: PlanarPricesInPositiveCharacteristic §2.2(b) |
| §11(d) | 11.4 | same |
| §12(a) | 12.1 | same; "substitutes (Part II §4(a))" moved to 0.4 |
| §12(b) | 12.2 | same |
| §12(c) | 12.3 | same; "Part II §4(c)" moved to 0.4 |
| §13(a) | 13.1 | same |
| §13(b) and its closing sentence | 13.2 | same |
| Not in this part | Scope and ownership | same |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; `sources.toml` | reworded |
| Suggested name | the roadmap's name | same |
| Licence class | `sources.toml` (author-page, Apache-2.0) | same |

## Beyond the filed text

- Layer 0:
  - (M6) in 0.1;
  - renaming (0.2), windows and glued maps with their partner, connectedness and area facts (0.3), and the substitution theorem (0.4), moved down from Part II.
- The general forms G1 (3.1(a), 4.3(a)), G2 (3.2(b)), G3 (7.4) and G4 (10.1(b), 11.1(b), 11.3(b)).
- The exact count of boundaries 2^(l·s₁ + 2l·s₂) as a statement of 7.1 (the filed Check states it).
- The API bullets of 2.1 (identity, composites) and 12.2 (finitely many records).
- Checks added throughout (table above):
  - the one-record kit and its one-part cut deck, used as a running example from 1.1 to 13.2;
  - the incompatible map;
  - the non-examples of 3.1, 4.2, 5.1, 5.2, 5.3, 6.2 and 7.4;
  - the open-lift non-example of 0.4.
- The conventions witness for realisation.
- The downstream consumers mapped to the design's ids.

## Doubts about the filed text

- No filed statement was found false, and every filed status was borne out. Each declaration named in the filed Source lines was found in the file named, at commit 25d68c0, with a proof and no `sorry`.
- *Plain slips of numbering, corrected.*
  - Part I's filed numbers are followed to its package ids (table above).
  - "W lifts openly along its ports in order (Part I §4(b))" is NoPatchRuleByDiagonalization §2.1.
  - "Part I §10(a)" cuts is NoPatchRuleByDiagonalization §2.3, which now allows K = 0 and names that need not be distinct, so the filed cap K ∈ ℕ is carried without the triage's C4 restriction.
- *Citations the rules refuse.* The filed citations of NoPatchRuleByDiagonalizationPartII (§1(b)–(c), §§3–5, §4(a)–(c)) are refused: that roadmap is neither in the merge order nor a roadmap pull request. They are recorded as the gap `windows-and-substitution-in-panels` and stated in 0.2–0.4, except "a panel is limited by 0", which PlanarPricesInPositiveCharacteristic §2.2(b) states.
- *A hypothesis kept as filed.* The filed §7(b) asks smallness of every rule at width l. Only the bound on messages is used; the bound on states and weights is part of the filed hypothesis and is kept.

## Untrusted text

Nothing in the filed text, the triage, the supplier READMEs or the Lean files asked for any action outside this job.
