# PORT-NoPatchRuleByDiagonalizationPartX

Port of the accepted package `packages/NoPatchRuleByDiagonalizationPartX` into `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/{README.md,Suggested.lean,metadata.toml}` of the roadmap repository.

- Branch: `roadmap/no-patch-rule-by-diagonalization-part-x`, from main at 5006ff2.
- Head commit: `d48239748db38b44728d0b228c45342e4f560a8e`, "NoPatchRuleByDiagonalizationPartX: roadmap (README, Suggested.lean, metadata)". It adds the three files of the folder and changes nothing outside it.

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartX.Suggested`:

```
warning: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/Suggested.lean:696:8: declaration uses `sorry`
warning: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/Suggested.lean:709:8: declaration uses `sorry`
Build completed successfully (2264 jobs).
```

There are 2 warnings, both `declaration uses sorry`: `value_eq_sum_profiles` (line 696) and `phaseB_of_compressionClause` (line 709). There is no other message.

## Gate

```
gate NoPatchRuleByDiagonalizationPartX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

This is the run on the committed tree. The run before the commit differed only in `dirty=1`, for the untracked folder.

## Draft pull request body

This roadmap serves, given named inputs, the two statements of DivisorClassesOnSurfacesOverFiniteFields and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. The DivisorClassesOnSurfacesOverFiniteFields statements are: for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds. All of these are reached through the failure of the patch rule, proved by the diagonal argument of NoPatchRuleByDiagonalization: modulo a prime through PlanarPricesInPositiveCharacteristic, and dyadically through ArithmeticTensorProductFormula.

As the tenth and last part of that argument, this roadmap proves phase B, the input (I4_φ): in every reading φ (dyadic, or modulo an integer m ≥ 2), the compression property implies that every soup small and fast of type A is 1/4-near, at every input, a soup small and fast of type B. It proves more: one clause of the compression property, at (p, z, t) = (10^1400, 10^1000 − 5·10^899, 10000), already gives phase B with the same threshold. The route has four steps:
1. Group the valid multisets of the soup by key into *jobs*, each described by the sorted list of its net public charges. The value then factors exactly over *profiles* of jobs, for any injective numberings of the public coordinates and of the rows.
2. Compute every factor with one slab per job length, by the slab theorem of NoPatchRuleByDiagonalizationPartIV.
3. Replace each product of factors by a bundle value of the kits of a compression, within 1/4 in total.
4. Decorate the kit records with the packets of their job and check them worker by worker, with socket and token charges that decode every valid multiset uniquely. These records are the rows of an output soup, small and fast of type B, whose value is exactly the compressed value.

Layer 4 then closes the diagonal argument. Each of the seven classes and four inputs is proved in the part named for it, so the patch rule fails in every reading with no hypothesis. With the step from the crossing rule in NoPatchRuleByDiagonalizationPartVI, the crossing rule with integer errors fails too, and so does the two-error crossing rule, the statement of ArithmeticTensorPricesPartII §8.1. `Suggested.lean` states three theorems:
- the exact factorisation over profiles (`value_eq_sum_profiles`);
- phase B from one clause (`phaseB_of_compressionClause`);
- (I4_φ), derived from the clause form (`phaseB_of_compressionProperty`).

## Dependencies that are still pull requests

Suppliers named on *Needs:* lines that are open roadmap pull requests:
- NoPatchRuleByDiagonalization
- NoPatchRuleByDiagonalizationPartII
- NoPatchRuleByDiagonalizationPartIII
- NoPatchRuleByDiagonalizationPartIV
- NoPatchRuleByDiagonalizationPartV
- NoPatchRuleByDiagonalizationPartVI
- NoPatchRuleByDiagonalizationPartVII
- NoPatchRuleByDiagonalizationPartVIII
- ArithmeticTensorPricesPartII

NoPatchRuleByDiagonalizationPartIX is also a supplier on *Needs:* lines (3.1, 3.3, 4.1). It is in neither place: it is not a pull request and not on main, only a board package (accepted design, at the package stage). It is earlier in the merge order.

Named in prose only, for comparison, the end goals or the chain:
- open pull requests: PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormula, DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing;
- on main: ArithmeticTensorPrices (§5.1, on a *Needs:* line of 4.2) and TateShafarevichFiniteness.

Dependency check:

```
depcheck: 104 roadmaps, 470 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form:
- three headline statements: two with `sorry`, and the third derived from the second in two tactics;
- the simple definitions these statements need, with real bodies. These restate the objects of NoPatchRuleByDiagonalization in this roadmap's namespace, since a roadmap file imports no other;
- no sorry'd data, no `set_option`, no padding;
- four Mathlib imports and no Tau Ceti module.

The ported file is byte-identical to the package's.

## Supplier replacements and duplication removals

None. The duplication sweep was done by object:
- **Pinned Tau Ceti.** No soup, patch rule, bundle value, compression or phase B. The only hits for these words are unrelated, e.g. `phaseBlockBernoulli` in `TauCeti/Probability/Ergodic/Bernoulli/Block.lean`.
- **Mathlib.** No sorted encoding of finitely supported vectors with bounded amounts. The route of 1.1 already cites the Mathlib declarations it uses.
- **Roadmaps.** Main, all 472 open roadmap pull requests (through `roadmaps grep`) and the board packages were searched for: packet lists, public sums or rows or coordinates, output soups, decorated rows, token charges, compressed stages and values, phase B from the compression property, and allowed profiles or profiles of jobs. The only hits are of two kinds:
  - unrelated uses of the words, such as "decoration" in other senses and "allowed profiles" of LocalGaloisDeformationRingsPartII;
  - the sibling parts naming this part as the route of (I4_φ). That is NoPatchRuleByDiagonalization §4.3 ("(I4_φ) CP_φ implies PB_φ. Part X."), the Downstream consumers of Parts V, VII, VIII and IX, and Part VI §5.4 Uses.
- **Shared objects, checked.**
  - NoPatchRuleByDiagonalizationPartV §6.2 defines abstract "jobs" (any J → K with faithful emissions). This roadmap instantiates them and cites §§6.1–6.3; it restates nothing.
  - ArithmeticTensorPricesPartII §8.1(e) and PlanarPricesInPositiveCharacteristic §2.4 (e_m) state the dyadic and modulo-m instances of (I4_φ), with locators only and no route. The filed text makes this roadmap the owner of the route in every reading. To make that explicit, the port adds one clause to the 3.4 bullet of "Scope and ownership" saying how 3.4(a) differs from those two statements. The Comparison of 3.4 already said so.

## Changes made in the port

All four changes are in `README.md`; `Suggested.lean` and `metadata.toml` are the package's.

1. **Conventions, bullet "Numbering"** (review REV-PKG N01, a format note): applied. The bullet mapped the plan's lettered numbering (§1–§11) to the sections, a numbering no file of the repository carries. It is now "**General forms.**", keeping the useful sentence: which clauses state the general forms of which. One clause is added saying what each generalisation is: every linear order, any injective numbering, one clause of the compression property. The mapping from the filed numbering to the sections is in the table under `## Filed text` below.
2. **Summary, first headline**: "every family of slabs with at least one terminal, at most … has a compression" → "every family of slabs, each with at least one terminal, at most …, has a compression". The quantifier is per slab, as in 2.2 and NoPatchRuleByDiagonalization §3.4.
3. **4.2**: "…, now with every input proved." → "…; here it holds with every input proved." This removes a time-relative word.
4. **Scope and ownership, the 3.4 bullet**: added the clause on how 3.4(a) differs from ArithmeticTensorPricesPartII §8.1(e) and PlanarPricesInPositiveCharacteristic §2.4 (e_m) (see above).

The other remarks of the accepted review are handled as follows:
- **C02** (the packet presentation) and **C03** (the docstring on the two crossing rules) were already applied in the package by the red-team fix rounds.
- **C01**, restoring `§` on the five citations of NoPatchRuleByDiagonalizationPartIX, is **not applied**. I tested the signed form on a copy: the section check then reports 5 `UNRESOLVED` lines ("no roadmap has that name") at the *Needs:* lines of 3.1, 3.3 and 4.1. The review conditioned the change on Part IX's README being readable, and it still is not: there is no README on main and no open pull request. The bare form passes and stays, as the two red-team rounds settled.

## Unresolved

- **The five citations of NoPatchRuleByDiagonalizationPartIX** stay without a section sign on the *Needs:* lines of 3.1, 3.3 and 4.1 and in the Dependencies of Layers 3 and 4. They read `NoPatchRuleByDiagonalizationPartIX 4.1`, `… 4.2`, `… 1.3`, `… 3.3` and `… 11.1`.
  - This roadmap has its own sections 1.3, 3.3, 4.1 and 4.2. So, by the brief's description of the tools, the section-level edges to Part IX are not read from these lines; the roadmap-level edge is (depcheck counts it).
  - Each of the five ids heads the cited section in Part IX's accepted design: 1.3 The class (GA), 3.3 The class (MS), 4.1 Balance as inequalities, 4.2 Emission of socket charges, 11.1 Compression implies phase A. Each states what is used.
  - **To do once Part IX's pull request is open**, with the ids it carries then: restore the signs, as `NoPatchRuleByDiagonalizationPartIX §4.1`, `§4.2` and `§§1.3, 3.3 and 11.1`.
- **Ownership against open pull requests** was checked for all 472 open roadmap pull requests (through `roadmaps grep`) and the board packages, not only the 105 checked out. Part IX could be read only in its board design.
- **The citation leads** (the 23 the worker found with `roadmaps resolve`):
  - "NoPatchRuleByDiagonalizationPartIX §4.2 found nowhere": Part IX is a board package only (see above).
  - The 22 "Lean names found nowhere" are all declarations of this roadmap's `Suggested.lean`. The gate's `readme-ids-missing=0` confirms it.
- **The library near-matches**: the two same-name hits are unrelated.
  - `LocalRule.Small` against Mathlib's universe-smallness `Small` (`Mathlib/Logic/Small/Defs.lean`).
  - `Balanced` against Mathlib's balanced sets of `Mathlib/Analysis/LocallyConvex/Basic.lean`. This roadmap's `Balanced` lives in its own namespace.
  - The three theorems were not among the 80 declarations the tool searched. By object, the pins have no soup or compression (above).

## Elaborated signatures

I put `#check @name` for all 87 declarations of `Suggested.lean` in one scratch file importing the built module and elaborated it once: no error. I compared each type with its README statement:
- `value_eq_sum_profiles` carries φ, the scale (implicit), `A.SmallA`, `A.FastA`, both numberings with their injectivity, and the input. Its conclusion is `A.value φ x = ∑ᶠ J : {J // A.Allowed x J}, φ.weight (A.temperature J) * ∏ j ∈ J, (A.factor oc orow j : ℝ)`, as README 1.3(f) states it.
- `phaseB_of_compressionClause` takes the clause at `(10 ^ 1400) (10 ^ 1000 - 5 * 10 ^ 899) 10000 T₀` and concludes at every scale with `T₀ ≤ s.T` (README 3.4(b)).
- `phaseB_of_compressionProperty : ∀ φ, CompressionProperty φ → PhaseB φ` (README 3.4(a)).

No binder is lost: the definitions carry their hypotheses in their own signatures, and no section `variable` carries a hypothesis. Nothing changed, the file being the package's.

## Supplier citations

Each cited section was checked at the head of its open pull request, or on main, or for Part IX in its board design. Each exists and has the subject used.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 3.3 | NoPatchRuleByDiagonalizationPartIV §4.6 "Fast soups and loads" | yes | yes | |
| 1.3, 2.1, 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.1, 1.3, 1.4, 1.8, 2.1–2.3, 3.3–3.5, 4.1–4.3, 4.5, 6.4, 7.4, 8.2 | yes, each heading at the head | yes (slab theorem §6.4, padding §7.4, grade arithmetic §8.2) | |
| 1.2, 1.3, 3.2, 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, validity, group sparsity, smallness, fastness | |
| 1.2–3.4 | NoPatchRuleByDiagonalization §§1.1–1.4, 2.1, 3.1, 3.3, 3.4 | yes | yes: readings, nearness (b)(ii), scales, bit language, panels, values, kits, compressions, CP_φ | |
| 3.4, 4.1 | NoPatchRuleByDiagonalization §§3.2, 4.1–4.3, 5.1, 5.2 | yes | yes: PR_φ, the classes, PB_φ, (I4_φ) "Part X", the diagonal, the failure (`not_patchRule`) | |
| 1.3, 3.1, 3.2, 4.1 | NoPatchRuleByDiagonalizationPartV §§6.1, 6.2, 6.3, 8.1 | yes | yes: tapes for any linear order; faithful emissions (i)–(iv); capsule count (#K·e·#Q + 1)^t; host diagonal | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1, 1.3 | yes | yes: realisations are panels; a nonzero balanced multiset with at most one root is a configuration at exactly one x; "roots" in its Conventions | |
| 3.1, 3.3, 4.1 | NoPatchRuleByDiagonalizationPartIX 4.1, 4.2, 1.3, 3.3, 11.1 | yes (board design) | yes: balance ⟺ socket charges ≤ 0 for every set of keys; emission at cost 8k, k ≥ 1; (GA); (MS); (I3_φ) | unsigned, see Unresolved |
| 4.1 | NoPatchRuleByDiagonalizationPartII §§3.2, 4.3 | yes | yes: (OL), (SR) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 | yes | yes: (NS), (PC), (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | yes | yes: (I2_φ) | §12.1 cited in a Check only |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §§1.1, 5.4 | yes | yes: CR, (a) CR ⟺ two-error rule, the Checks on D = 1 and A = 0; (b) CR ⇒ PR dyadic | |
| 4.2 | ArithmeticTensorPrices §5.1 (main) | yes | yes: the two-error crossing rule | |

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, readings | ω_φ(−1); μ_φ | dyadic 1/2, modulo 2 0; μ = 2 in both | witness true | none |
| Conventions, constants | Ω·B(1) against the cap of type B | z₀ + 1 = 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899 ⟺ 1 ≤ 4·10^899 | holds | none |
| Lean junk values | natural subtractions `10^1000 - 5*10^899`, `10^1000 - 10^900`, `10^1000 - 10^899` | all positive (5·10^899, 9·10^899, 9·10^899 below 10^1000) | no truncation | none |
| 1.1 sorted lists (a)–(d) | C = {0,1,2}, b = 0 and 1; n = 0; zero amount; repeated coordinate | b = 0: 1, 6, 12, 8 lists of lengths 0–3, 27 lists, 27 distinct summaries; b = 1: 1, 12, 48, 64, 125 lists, 125 distinct summaries (script); ((c,0)) and () share summary 0 with lengths 1 ≠ 0; ((c,1),(c,1)) has entry 2 ≠ 1 | bijection with the vectors, both exclusions needed | none |
| 1.2 public sums | two rows (1 at c, e = −1); cancelling pair; negexp sign; offsets from every processor | π = (2; 2, −2, 2), load 4 = 1 + 3; cancelling pair π = (0; 2, 0, 0), load 1 < 3; with +e at negexp, e = −D − 1 admitted; with N offsets the clauses read #μ ≤ N·cap, −e ≤ N·D | Checks true | none |
| 1.2(c) exponents | k = B(10^200) | b₀k + 3 = B(10^950 + 10^200) + 3 < B(10^960); 10^950·T + 10^200·T + B(10^200) ≤ 3B(10^200) < B(10^220) | holds at every scale | none |
| 1.3(d)/(f), `value_eq_sum_profiles` | the README's five-row soup, all four inputs, both readings; Q = 7; offsets from both processors; brute force of both sides (script) | LHS = RHS = −5/2, −5/4, 1/4, −1/2 (dyadic) and −2, −1, −1, −1 (mod 3); Q = 7: −2, −5/4, 5/4, −1/2 (dyadic), −1, −1, 0, −1 (mod 3); both processors: −47/8, −69/16, −1, −3/2; largest grouped load of a valid multiset 8 | identity holds; the two wrong variants differ as the Check says | none |
| 1.3(f) injectivity | (i) c and count numbered alike; (ii) two rows numbered alike | (i) A_φ = 2 (valid: ∅, {r}), RHS 1; (ii) A_φ = 6 (six multisets of ≤ 2 rows), RHS 1 + 2 + 3 = 6; with equal row numbers {r, r′} has 2 ascending tapes, factor 1 + 2 + 1 = 4, RHS 7 | both injectivity hypotheses needed, and in the Lean signature | none |
| 1.3(e) count | exponents | Q·(B(10^200) + B(10^225) + 10^960·T + 1) ≤ 3N·B(peak − gap + 10^226) < N·B(z₀), as gap/2 − 10^226 ≥ 1 and 3 < B(1) | holds | none |
| 1.3 empty profile; zero factor | J = ∅; a job with an amount 0 | ω_φ(0)·1 = 1 = term of ∅; no execution, factor 0 | holds | none |
| 2.1 slabs | n = 0; exponents | terminals(0) = t₀ ≥ 1; P·t₀ = B(10^960 + 10^230) ≤ B(10^1100); (3B(10^1100))^4 = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400); Q·t₀ = 3N·B(peak − gap + 10^230) < Ω; B(10^200) + B(10^225) ≤ B(10^230) | holds | none |
| 2.2 stage | empty profile; modulo m; count in (c) | bundle(∅) = κ_φ(0,0) = 1 (gate accepts (0,0), NoPatchRuleByDiagonalization §3.4 Checks); Ω + 2 ≤ Ω·B(1); err(2) = 1/4; mod m only temperature 0 counts | holds | none |
| 2.2 / Summary, the quantifier of the clause | "family of slabs with at least one terminal" | NoPatchRuleByDiagonalization §3.4 and `CompressionClause` ask `∀ a, 1 ≤ b a`, each slab | wording ambiguous in the Summary | Summary reworded "each with" |
| 3.1 tokens | n = 1, t₀ = 2, bits(j) = (1,0 | 0,1), x with position-0 bits swapped; all 16 inputs (script) | charge at (0,0,0) = 1 − 0 = 1 > 0; with the slot address 1 of 16 inputs passes (x = bits(j)); without it 4 pass | address needed | none |
| 3.1 roots | {r, r} for a one-record kit | balanced, 2 roots, configuration at no x (NoPatchRuleByDiagonalizationPartVII §1.1 Checks) | roots ≤ 1 needed | none |
| 3.2 output soup | empty multiset; two jobs of one key, different lengths | ∅ valid iff A's ∅ valid and every l(δ) ≥ 0; two roots at one key exceed threshold 1 | Checks true | none |
| 3.3 cost outline | budget inequalities | 10^960·T + B(10100) < B(20000); 3(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); B(1) + 1 ≤ B(2); D = 2^(2B(10^6)) ≤ 2^(B(10^200)) | inequalities hold; route an outline as filed | none |
| 3.4 phase B | caps; (b) ⇒ (a) | cap ratio B(peak + 10^20)/B(z₀ + 1) = B(10^20 + 5·10^899 − 1); (a) from (b) elaborates | holds | Scope clause on ownership |
| 4.1 failure | modulus 1; budgets | at m = 1, z = 1 gives abs(1 − 1) = 0 ≤ 1/2, no contradiction; 1/4 + 1/4 = 1/2 < 1; eleven rows, each heading found | holds as far as the named sections | none |
| 4.2 CR | D = 1; A = 0 | D = 1 holds with C = 1 (two terms at w = 1); A = 0 holds with no term (NoPatchRuleByDiagonalizationPartVI §1.1 Checks) | failure at D ≥ 2, A ≥ 1 | "now" removed |
| Lean context | `#check @` of 87 declarations | all elaborate; no section binder | hypotheses in scope | none |

## Filed text

The filed text numbers the sections of this part §1–§11 and cites other parts in a lettered numbering. It is carried section by section as below. Its citations follow the cited roadmaps to the sections they carry at their heads, with the same content:
- Part I §1(c) → NoPatchRuleByDiagonalization §1.2; Part I §2 → §1.3; Part I §3 → §1.4; Part I §5 → ArithmeticTensorPricesPartII §8.1 with NoPatchRuleByDiagonalization §3.1; Part I §6(c) → §3.2; Part I §7 → §§3.3–3.4; Part I §§9–11 → §§4.1–4.3; Part I §12 → §§5.1–5.2.
- Part IV §6(d) → NoPatchRuleByDiagonalizationPartIV §6.4, and the other Part IV citations likewise.
- Part V §6 → NoPatchRuleByDiagonalizationPartV §§6.1–6.3; Part V §8 → §8.1.
- Part VI §1 → NoPatchRuleByDiagonalizationPartVI §1.1; Part VI §14(b) → §5.4(b).
- Part VII §1(a), (c) → NoPatchRuleByDiagonalizationPartVII §§1.1, 1.3.
- Part VIII §§12, 13 → NoPatchRuleByDiagonalizationPartVIII §§12.1, 13.1.
- Part IX §§1(c), 3(c), 4(a)–(b), 11 → NoPatchRuleByDiagonalizationPartIX 1.3, 3.3, 4.1–4.2, 11.1.
- Part II §§3(d), 5(c) → NoPatchRuleByDiagonalizationPartII §§3.2(b), 4.3.
- Part III §§3(c), 5, 10 → NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4.
- PlanarPricesInPositiveCharacteristic §1(b), §1(c), §2 → its §§2.4, 2.5, 3.2–3.3.

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 Sorted packet lists | 1.1 (a)–(c) | same; (d) added as the general form |
| §2 Starters and public coordinates | 1.2 (a)–(d) | same (soups through ArithmeticTensorPricesPartII §8.1, where NoPatchRuleByDiagonalization takes them from) |
| §3 Jobs, profiles and the factorisation | 1.3 (a)–(e); Lean `value_eq_sum_profiles` in the form (f) | same; (f) added as the general form |
| §4 One slab per job length | 2.1 (a), (b) | same; statuses carried as "Route detail: (a) in full given the cost clauses, which are an outline; (b) in full" |
| §5 The compressed stage | 2.2 (a)–(d) | same; (e) added |
| §6 Decorated records and their decoding | 3.1 (a)–(d) | same; the Lemma cited: NoPatchRuleByDiagonalizationPartIX §4.1 (filed "Part IX §4(a)"), with its route and status there |
| §7 The output soup | 3.2 (a)–(e) | same |
| §8 The output soup is fast of type B | 3.3 | same; an outline, as filed (T2) |
| §9 Phase B | 3.4(a); Lean `phaseB_of_compressionProperty` | same; (b) added (Lean `phaseB_of_compressionClause`) |
| §10 The patch rule fails in either reading | 4.1 (table and route) | cited: NoPatchRuleByDiagonalization §5.2 (`not_patchRule` in that roadmap's Lean file). 4.1(b) states the failure, the table names the eleven proving sections, and the route is the filed one. The cited statement is the same proposition; §5.2 holds it "as far as the named statements do", and 4.1 has every named statement proved in its part. |
| §11 The crossing rule fails in the dyadic reading | 4.2 | same for CR (stated in README 4.2, not in Lean); the two-error corollary is cited: ArithmeticTensorPricesPartII §8.1 (`not_crossingRule` in that roadmap's Lean file), equivalent to CR's failure by NoPatchRuleByDiagonalizationPartVI §1.1(a) |

The filed end goal ("Why it matters for the library", a supplier roadmap) opens the README's Summary in its own words and opens the pull-request body above. No `corrected:` row exists in the package reports.

## Beyond the filed text

From the package, kept:
- the general forms 1.1(d), 1.3(f), 2.2(e) and 3.4(b), each with its route;
- the fastness of the packet and public-coordinate presentations (1.3, route step 7);
- the computed Checks: the five-row instance, the injectivity witnesses, the token address, socket charges;
- the Comparisons of 3.4, 4.1 and 4.2;
- `Suggested.lean`.

Added in the port:
- the clause in "Scope and ownership" on how 3.4(a) differs from ArithmeticTensorPricesPartII §8.1(e) and PlanarPricesInPositiveCharacteristic §2.4 (e_m);
- the explanatory clause of the "General forms" convention.

## Doubts about the filed text

- **The named development.** The statuses "proved in the collection's Lean development" (OAI26lib at commit 25d68c0) are carried as filed. In this port I did not open the library. The accepted package review read all 28 files named and the 216 declaration names of the Locator lines at that commit.
- **The section numbers.** The filed citations use the plan's lettered numbering of the parts. They are followed to the sections the cited roadmaps carry, as listed under `## Filed text`. This is a mapping of the same content, not a change of statement.
- No filed statement is believed false.


Pull request: #8417 (roadmap/no-patch-rule-by-diagonalization-part-x at d482397)
