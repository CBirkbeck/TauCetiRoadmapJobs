# FIX-DESIGN-ArithmeticTensorProductFormulaPartV~4

This round repairs the design after REV-DESIGN-ArithmeticTensorProductFormulaPartV~3 (head 749584b). The review's list numbers its findings F01–F03, and its summary calls them R01–R03; each pair is one finding. Files changed: `packages/ArithmeticTensorProductFormulaPartV/design/README.md` and `packages/ArithmeticTensorProductFormulaPartV/design/plan.json`. `sources.toml` is unchanged.

I read the three suppliers at the heads the section check names: ArithmeticTensorProductFormulaPartIV at a9f7484, ArithmeticTensorProductFormulaPartVI at 29c6cc1 and ArithmeticTensorProductFormulaPartVIII at 10aee75. None of them cites this roadmap on a *Needs:* line or in a Dependencies paragraph. Part IV names this roadmap only in status lines and prose (its §5.2 status, its §8.1 status, Downstream consumers, Scope). On the board's `origin/main`, merge-order/ORDER.txt has Part VI at line 531, Part IV at 553, Part VIII at 554 and Part VII at 555. This design therefore lands after Part VIII and before Part VII, and Part VII cites it.

## F01 (P2) — applied

Verified. At a9f7484, Part IV states the following, and they are the same objects as here:
- scales (§1.1(a), the same 21 values and inequalities; P and q are exact powers of two) and Large_k (§1.2(b));
- z-closeness of rationals (§2.1(a));
- paid functions, by the same eight rules with the same costs (§5.1), and soundness (§5.2(ii), "stated; proved in a later part");
- the rail view and the return rail (§7.2(b)), Trip (§7.4(d)) and the barrier class (B) (§8.1);
- tips σ·e_i (Conventions).

Old → new:
- 8.4, 9.4, 10.2 and 10.3 restated Part IV's definitions. They now cite them, keeping the deck, the scale bounds and the Checks.
- 8.3 and 10.1 now say they prove Part IV §5.2(ii) and (B).
- The Summary, the reading guide, Downstream consumers, Scope, the contracts and plan.json now name Part IV as a supplier.

Pattern: the Needs and Dependencies of 8.3, 8.4, 9.1, 9.3, 9.4, 10.1, 10.2 and 10.3 cite Part IV §§1.1, 1.2, 2.1, 5.1, 5.2, 7.2, 7.4 and 8.1 where those objects are used. The 8.3 and 10.1 Checks also point to Part IV's Checks.

Checks kept, by the rule against deleting sanity checks:
- Negative costs (the repaired induction) and Moving multiplies the cost, which Part IV lacks.
- The wire Check, which the 8.3 and 9.1 Checks use.
- The Checks of 9.4, 10.2 and 10.3. They test the cited definitions and own nothing.

## F02 (P2) — applied

Verified. Part VI §6.1(a) (29c6cc1) defines 𝒞-meshes for every pseudometric family: connected involutions with the centre property. Every class of 1.1 is such a family, so this is the object of 6.1.

Old → new:
- 6.1 defined meshes. It now says they are those of Part VI §6.1(a), on the ports {1, …, N}, with routes for steps. Its Needs adds Part VI §6.1, its status becomes "notation", and both Checks are kept.
- 6.4's Needs and Layer 6's Dependencies add Part VI §6.1.
- Scope now reads "the existence of meshes for every class that excludes a cube".
- The Part VI consumer line now says what Part VI says of this roadmap, and that 6.4(e) with s₀ = r gives Part VI's hypothesis (M).

## F03 (P2) — applied

Verified. Part VIII §0.7 (10aee75) states the same frame data, rows, fits, pairs, chains, catalyst, credit and probe, and (edge) and (chain), for wire pseudometrics of dual-test prices over ℚ. It also states the orientation class.

Old → new:
- 7.2(b) restated the frame. It now cites Part VIII §0.7 for the frame and its rows, notes that tips there are axes here, and reads fitting, pairs and chains for any class. η-validity for 𝒞 stays here. The Needs adds §1.1 and Part VIII §0.7.
- 7.3(iii) says its last sentence is Part VIII's orientation class.
- The Scope and consumer lines are corrected, and plan.json follows.

## Small correction C01 — applied

"Clause labels" gains one sentence. The bound H(L, f) ≤ a·ln 2 on a layout is the last sentence of the family's clause 8(b), and here it is the last sentence of 8.3(a). This matches Part IV §5.2's status line, "its route is ArithmeticTensorProductFormulaPartV §8(b)".

## Checks

Dependency check (`gate --candidate`, the job's ORDER.txt):

```text
candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
note: supplier ArithmeticTensorProductFormulaPartIV of ArithmeticTensorProductFormulaPartV is not in the merge order; it must be inserted before ArithmeticTensorProductFormulaPartV
note: supplier ArithmeticTensorProductFormulaPartVI of ArithmeticTensorProductFormulaPartV is not in the merge order; it must be inserted before ArithmeticTensorProductFormulaPartV
note: supplier ArithmeticTensorProductFormulaPartVIII of ArithmeticTensorProductFormulaPartV is not in the merge order; it must be inserted before ArithmeticTensorProductFormulaPartV
depcheck: 86 roadmaps, 347 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The three notes come from the job branch's stale ORDER.txt. The board's `origin/main` ORDER.txt has all three suppliers. Run against a copy of that file (informative only):

```text
candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartVIII (the intake inserts it when its design is accepted)
depcheck: 89 roadmaps, 371 edges, 0 problem(s)
```

Section check (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVIII (#8092 at 10aee75); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484)
sections: 0 finding(s) against c083026f2143 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- `validate_plan`: `[]`. `design_summary`: 10 layers, 33 targets, 70 tests, 2 gaps (2 for suppliers). plan.json is written with `json.dumps(indent=1, ensure_ascii=False)`, as before.
- `roadmaps resolve`: one lead, "CATZeroSpaces §5.3: CATZeroSpaces has no 5.3". That is the planned addition, as in every earlier round. No Lean names were flagged.
- A mechanical scan compared the own ids each section's text names with its Needs line. The only hits were source locators (OAI26 (4.5), ATG 6.1 and others), supplier ids, and the forward pointer "10.1 uses only …" in 10.2. That pointer was already there and is not a need. So 10.1 gets §10.3 back and 10.3 gets §8.4 back, since their texts name them.
- There is no `Suggested.lean` at the design stage, so nothing was elaborated.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.1, 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes (29c6cc1) | yes | (a): 𝒞-mesh on a nonempty finite set, any pseudometric family; M = 1 allowed (batches need M ≥ 2) |
| 7.2, 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes (10aee75) | yes | frame data, rows, fits, pairs, chains, catalyst/credit/probe, η-validity for d_p, orientation class |
| 8.3 | ArithmeticTensorProductFormulaPartIV §§5.1, 5.2 | yes (a9f7484) | yes | eight rules, same costs; 5.2(ii) = last sentence of 8.3(a) |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1 | yes | yes | "seen at" and the (pull) relation as recalled |
| 9.1 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | return rail and its payment at 2k·n |
| 9.3 | ArithmeticTensorProductFormulaPartIV §§2.1, 5.1, 7.2 | yes | yes | closeness, Paid, rail view, ret |
| 9.4 | ArithmeticTensorProductFormulaPartIV §§2.1, 7.2; ArithmeticTensorPrices §3.1 | yes (main for ArithmeticTensorPrices) | yes | Part IV §2.1(a) identifies ≈_z with §3.1 for rationals |
| 10.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4, 8.1 | yes | yes | scale, Large_k, Trip, (B) for k ≥ 2 |
| 10.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2 | yes | yes | values, exact P and q ("Powers of two"), four nested eventualities |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | truncated difference 2k·E − E/r^500 equals the real one |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.1 = Part VI §6.1(a) | N = 1, d = 0; hypercube e = 16, 64 | one point: member 0, mean 0 ≤ 3, connected vacuously; E\|Bin(2m,½) − m\| = m·C(2m,m)/4^m: m = 8 → 1.5710, m = 32 → 3.1789 > 3 | definitions agree; Checks hold | citation |
| (M) from 6.4(e), s₀ = r | d ≤ 2; d > 2; r = 1 | e ≥ r: max(2,d)^r = max(2^r, d^r) ≤ 2^e; 2^e ≥ 2 forces d ≥ 1 (connectivity) | holds | consumer line |
| 7.2(b) for 𝒞 vs Part VIII §0.7 | 𝒞 = 𝒞_ℚ, S = ∅; S nonempty | Σ ∋ o, so no rows into ∅: both vacuous; nonempty S: 𝒞_ℚ(S) = {d_p} (1.3(vi)) | the two validities coincide for 𝒞_ℚ | citation |
| 7.3(iii), 𝒞_ℚ case | k = 1, η = 1/2 | m = 7, L = 1372, chain (1/7)(7·1372 + 3) = 1372.43 ≤ 1372.5; caps c(o, δ_a) = L, c(π⁺, π⁻) = 2M | holds; = orientation class | identification |
| 8.3(a) last sentence = Part IV §5.2(ii) | a = −5 (f = 0); wire \|Y\| = 3, ‖p − q‖ = 1 | H(L, 0) = −∞ ≤ −5·ln 2; 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612 | holds | identification |
| 10.2 notation | minimal scale k = 1, M = g, R0 = g², R = g³, dS = g⁴ | R = 10^54 ≥ 10^36; P = 2^(h + 10000·dp − 4S), q = 2^(10S² − 20MS), S ≥ 2M | floors exact; bounds hold | citation |
| 10.3 truncation | k = 1, any scale | ⌊E/r^500⌋ ≤ E ≤ 2E = 2k·E | truncated = real | sentence added |
| 10.3 Check | general scale | ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋; r^900 = 2^(900R) ≤ 2^(900S) ≤ 2^(S⁴) ≤ E, so ⌊E/r^900⌋ ≥ 1; saving ≥ 2k ≥ 2 | holds; agrees with Part IV §7.4 Check | none |
| 10.1 = (B) | k = 2; k = 1 | (F_k) ⇒ ¬Trip at every scale of dim k ⇒ Large_k(¬Trip) (10.2); (B) asks k ≥ 2 only | holds for every k | identification |
| 9.4 closeness | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | j = 1: 0 ≤ 1/8; j = 0: 1/16 ≤ 1/8; \|1 − 8j\| ≥ 1 | same as Part IV ≈_z | none |

## Beyond the filed text

- 9.4's deck and 10.2's list of bounds every scale satisfies (unchanged; neither is filed as a Part IV object).
- 10.3's sentence that Part IV's truncated cost agrees with the real one.
- The consumer remark that 6.4(e) at s₀ = r gives Part VI's (M).
- Part VI §6.1 and Part VIII §0.7 as suppliers. The filed text states meshes (§6) and frames (§7(b)) here. They are now cited from the roadmaps that state them, by the rule "cite, do not restate".

## Doubts about the filed text

None new.

## For the maintainer

- **New supplier edges.** This design now cites ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI and ArithmeticTensorProductFormulaPartVIII. The intake should place it after Part VIII (554 on `origin/main`) and before Part VII (555), which cites it. The job branch's ORDER.txt lacks all three suppliers.
- **No names other roadmaps cite were changed.** No open roadmap cites §§8.4, 9.4, 10.2 or 10.3. Part VII cites §§6.1 and 6.4(e), which keep their ids and subjects. Part IV's status lines name "ArithmeticTensorProductFormulaPartV §8(b)" and "§10", which the clause-label convention now maps to 8.3(a) and 10.1.
- **Part VI's and Part VIII's own texts.** Part VI says this roadmap is "to construct 𝒞-meshes" for classes that exclude a cube. Part VIII says this roadmap is "to define validity for a class of pseudometrics and to prove the orientation class". Both now match this design.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Owned elsewhere (Part IV §§1, 2(a), 5, 7(b), (d), 8; tips in its Conventions) | Scope ("Owned elsewhere"), contracts "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV" | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01. Restores the filed citations of Part IV at its present numbering (§§1.1, 1.2, 2.1, 5.1, 5.2, 7.2, 7.4, 8.1). This replaces the own-section form of round 1's correction (FIX-DESIGN~2, F01), which rested on Part IV having no text then |
| §6, definition of a 𝒞-mesh | 6.1 | cited: ArithmeticTensorProductFormulaPartVI §6.1(a), the same definition for every pseudometric family; §6(e) unchanged in 6.4 |
| §7(b), frames, rows, pairs, chains | 7.2(b) | cited: ArithmeticTensorProductFormulaPartVIII §0.7 for the frame and its rows (stated there for d_p), read here for any class; η-validity for 𝒞 as filed |
| §7(iii) | 7.3(iii) | same; its 𝒞_ℚ case is identified with the orientation class of ArithmeticTensorProductFormulaPartVIII §0.7 |
| Layer 4 preamble (paid certificates of Part IV §5, eight rules) | Layer 8 introduction, 8.4 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (cited from ArithmeticTensorProductFormulaPartIV §5.1, as filed) |
| §8 (a), (b) and its Needs "Part IV §5 … its (ii) is the last sentence of (b)" | 8.2(b), 8.3(a), Needs of 8.3 | statements same; Needs corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (ArithmeticTensorProductFormulaPartIV §§5.1, 5.2); "Clause labels" records that the last sentence of 8(b) stands in 8.3(a) (C01) |
| §9 notation "With Part IV §§2(a), 7(b)" and Needs | 9.4; Needs of 9.1, 9.3, 9.4 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (cited from ArithmeticTensorProductFormulaPartIV §§2.1, 7.2 and its Conventions; the deck defined here) |
| §10 ("scale (Part IV §1(a))", "trip (Part IV §7(d))", "large scales (Part IV §1(b))", "barrier class (Part IV §8(B))") and its Needs | 10.1, 10.2, 10.3 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01. The filed citations are restored as ArithmeticTensorProductFormulaPartIV §§1.1, 7.4, 1.2 and 8.1, the statement is unchanged, and "whose hypothesis k ≥ 2 is not used" is kept |
