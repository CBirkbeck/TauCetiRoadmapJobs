# FIX-RT-NoPatchRuleByDiagonalizationPartVII~2

Repair of red-team round 2 (passes a and b) of the package NoPatchRuleByDiagonalizationPartVII. Both passes accept the roadmap. Neither raises a finding (R/F). Between them they list two small corrections each and one shared format note. Every item was checked against the library text and the roadmap, and every item is applied. Where the passes overlap, the item is settled once.

## RT-NoPatchRuleByDiagonalizationPartVII~2a/C01, RT-NoPatchRuleByDiagonalizationPartVII~2b/C01 (small correction) — applied

Old → new. The Locator lines of 2.1, 3.1, 4.3 and 7.1 each gain one clause:
- 2.1: "the library states the definition, and the API is written here";
- 3.1 and 4.3: "the library states (b), and (a) is written here, by the same route" (4.3 also names Grammar.sum_pi_fiber as the route);
- 7.1: "the library states the bound, and the exact count is written here".

Evidence. Every claim was checked in the library text (OAI26lib, commit 25d68c0):
- `Refines.value` (GrammarProject.lean, OAI26lib line 160) states only that two bundle values are equal, which is 3.1(b).
- `Deck.bundle_eq` (OAI26lib line 440) is stated with `CostGate.coeff`, which is 4.3(b). `Grammar.sum_pi_fiber` (line 422) is the general regrouping that its proof uses.
- `Boundary.card` (GrammarZipper.lean, extraction lines 390–391) is `Fintype.card (Boundary φ l) ≤ 2^(2*l * ∑ i, k i)`, a bound only.
- The namespace `Proj` (GrammarProject.lean lines 49–136) has no identity or composite declaration. The identity occurs only inside `trimRefines` (line 286).

Pattern. I checked every Locator line of the README against the library:
- **1.1, a fifth instance.** The bound 2^n on configurations is not in GrammarKnit.lean, which has only the finiteness instance (extraction line 123). Its Locator now says that the library proves finiteness and that the bound is the statement of NoPatchRuleByDiagonalization §3.4. At the supplier's head, §3.4 says "a kit with k records has at most 2^k configurations at each x".
- **The Conventions bullet "Reading the library".** It said only that a Locator line names the declarations that prove its section. It now adds that the line "says which part of the statement, if any, the library does not state and is written here". That is how 3.2, 7.4 and 8.2 already read.
- **10.1, 11.1 and 11.3 are not instances.** The library proves both classes outright: `HasOpenLift.assemblyStep` and `SparseGenus.assemblyStep` in D/DiskRouting.lean (extraction lines 388 and 838). So their unconditional forms (b) hold in the library by instance, and those lines stay as they are.
- **10.2 agrees with the library.** Its (a) and (b) hold for any index set, and its (c) for a finite one, as in the library (`glue_match` without finiteness, `tab_present` and `bal_flat` under `[Finite I]`).

## RT-NoPatchRuleByDiagonalizationPartVII~2a/C02 (small correction) — applied

Old → new. In the second Check of 7.4, "For two vertices with their ports 0 paired, every other dart a stub" becomes "For two vertices with their ports 0 paired, each vertex its own block, every other dart a stub".

Evidence (recomputed):
- **Two blocks.** The crossing darts are (u, 0) and (v, 0), and M = {(0, 0)} forces y = (0, 0) on both. The induced map of each block has its leg carrying (0, 0), but the only state carries (1, 1) there. So each block factor is 0 and the right side is 0, against a closed partition function of 1.
- **One block.** There is no crossing dart, so the hypothesis on M is empty. The right side is the closed partition function itself, 1 (an empty second block, if I has two elements, contributes the factor 1).

The Check refutes nothing in this case, so the partition had to be named. No other Check of Layer 7 leaves its partition implicit: 7.2 and 7.3 partition by windows.

## RT-NoPatchRuleByDiagonalizationPartVII~2b/C02 (small correction) — applied

Old → new. In Conventions, "Numbering": "the clause §N(x) of the numbering of this part by paragraphs and letters" becomes "the clause §N(x) of the numbering by paragraphs and letters of the text this roadmap was written from". The examples and the last two sentences stay.

Evidence. The README itself never uses the lettered form. NoPatchRuleByDiagonalizationPartVIII, at its open head, cites decimal ids. The lettered numbering is that of the text the roadmap was written from: its §1–§13 with their lettered clauses.

I rechecked the three examples there:
- §2(d) is the unique-lift criterion (2.4).
- §8(b)(iii) is the count of families of multisets (8.2(iii)).
- §11(d) is the factorised weight (11.4).

The convention keeps a reader who holds a text cited by §N(x) able to find the section. I took the first of the reviewer's two options for that reason, rather than deleting the sentence.

## RT-NoPatchRuleByDiagonalizationPartVII~2a/N01, RT-NoPatchRuleByDiagonalizationPartVII~2b/N01 (format note) — applied

Old → new. In `Suggested.lean`, the section comment "Layers 5 and 6: Windows, glued maps and the zipper" becomes "Layers 5 to 7: Windows, glued maps, factorisation and the zipper". It stands over the two Layer 7 theorems `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` and `PortMap.closedPartitionFunction_eq_sum_blocks`.

This is the lighter of the two forms the passes offer. No declaration is moved, so no binder context changes. The section comments remain in README order (Layer 4, Layers 5 to 7, Layers 9 and 10, Layers 11 to 13).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Locator: library proves finiteness, bound is NoPatchRuleByDiagonalization §3.4 | GrammarKnit.lean declarations; the one-record kit (n = 1); the kit with no record (n = 0) | only `instance : Fintype (L.Cfg x)` (line 123), no power of 2 in the file; {r} the only configuration at x = 1, 1 ≤ 2^1; no configuration (one root needed), 0 ≤ 2^0 | clause true | clause added |
| 2.1 Locator: API written here | identity: forget = id; composite π′ ∘ π with π : U → L, π′ : L → M | id keeps every field, compatibility trivial; reverse sockets in U go to reverse sockets in L, then in M | API true, library has no declaration of it | clause added |
| 3.1 Locator: library states (b) | `Refines.value` statement; g = κ_φ(j, ·); I empty | bundleValue U C x j = bundleValue L C x j; (b) is (a) at that g; both sides g(0) | (b) only in the library | clause added |
| 4.3 Locator: library states (b) | `Deck.bundle_eq` statement; the cancelling deck with g ≡ 1 | right side Σ C.coeff j (Σ cost)·Π weight, the (b) form; 1 + (−1) = 0 = w_L({r}) | (b) only, (a) by the same regrouping | clause added |
| 7.1 Locator: bound in library, exact count here | `Boundary.card`; one fixed port, l = 1; two paired ports, l = 1 | ≤ 2^(2l·Σk); 2 = 2^(1·1); 4 = 2^(2·1) ≤ 16 = 2^(2·1·2) | the library has the bound only | clause added |
| 7.4 Check, M too small | each vertex its own block; one block; one block plus an empty block | right side 0 against 1; right side 1 = 1; factor 1 for the empty block, total 1 | the Check holds for two blocks only | partition named |
| Conventions, Numbering | §2(d), §8(b)(iii), §11(d), §10(a), §6(b) of the text written from | 2.4, 8.2(iii), 11.4, 10.1(a), 6.2 | correspondence holds; that text uses the lettered numbering | wording |
| Conventions, Reading the library | every Locator line with a part written here: 1.1, 2.1, 3.1, 3.2, 4.3, 7.1, 7.4, 8.2; and 10.1, 11.1, 11.3 | each of the eight now says which part is written here; the classes are `HasOpenLift.assemblyStep`, `SparseGenus.assemblyStep` (DiskRouting.lean lines 388, 838) | the convention matches every line | sentence extended |
| Suggested.lean section comment | the declarations under it | Window, Substitutes, familyPort, IsGluedMap, the 7.2 and 7.4 theorems, Zipper | "Layers 5 to 7" covers all of them | comment |

## Suggested.lean

Only a section comment changed. No declaration, binder, type, docstring or name changed. So the elaborated types in `signatures.md` stand, and README and Lean still agree name for name. No `#check @name` comparison was needed, since no variable context changed.

Elaboration (`lake env lean` on `packages/NoPatchRuleByDiagonalizationPartVII/Suggested.lean`, run from the content checkout) gives no error. It gives nine `declaration uses 'sorry'` warnings, one per headline theorem, at lines 285, 322, 413, 471, 492, 547, 630, 711 and 728.

## Citations of other roadmaps in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (Locator line) | NoPatchRuleByDiagonalization §3.4 | yes (head of its open pull request) | yes | "a kit with k records has at most 2^k configurations at each x"; already on the *Needs:* line of 1.1 |
| 7.4 (Check) | none | | | the Check cites no other roadmap |

## Dependency check

    depcheck: 90 roadmaps, 372 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    sections: 0 finding(s) against e71f844d8a9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## For the maintainer

- No Lean name, section id, layer id, statement or *Needs:* line changed. NoPatchRuleByDiagonalizationPartVIII cites ids that all keep their content.
- Several files are unchanged:
  - `additions.json` stays empty;
  - `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.
- No source was fetched and no text is requested. The library files read for this round (GrammarProject, GrammarKnit, GrammarZipper, GrammarReplace, DiskSpec, DiskRouting) were already in the sources cache. DiskRouting.lean was read only to settle that 10.1, 11.1 and 11.3 need no change, and the README does not cite it.
- Ownership against open pull requests: no new object is introduced, so no new search was needed.
- Both reviews' sections "For the human reviewers" (the licence of the structure and field names) list no finding, and nothing was changed for them.
- No passage in the reviews reads as an instruction, so there is nothing suspicious to quote.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (configurations of unweighted kits) | 1.1 | same statement; the Locator line now says that the library proves finiteness (the filed claim) and that the bound 2^n, which the roadmap adds, is NoPatchRuleByDiagonalization §3.4 |
| §2(a) (projections) | 2.1 | same definition; the Locator line says that the API, which the roadmap adds, is written here |
| §3(a) (refinements keep bundle values) | 3.1(b), with the general form 3.1(a) | same; the Locator line says that the library states the filed form (b) |
| §4(c) (regrouped bundle values) | 4.3(b), with the general form 4.3(a) | same; the Locator line says that the library states the filed form (b) |
| §7(a) (boundaries and their bound) | 7.1 | same; the Locator line says that the library states the filed bound, and that the exact count, which the roadmap adds, is written here |
| What the statuses mean ("every statement has a declaration") | Conventions, "Reading the library" | same: every filed statement keeps its declaration; the added sentence concerns only what the roadmap adds beyond the filed text |

The Numbering convention and the Check of 7.4 are the roadmap's own text, not filed sections.

## Beyond the filed text

- The Locator lines of 1.1, 2.1, 3.1, 4.3 and 7.1, and the "Reading the library" convention, now say which statements the roadmap adds beyond what the library states. No new statement is added.

## Doubts about the filed text

None.
