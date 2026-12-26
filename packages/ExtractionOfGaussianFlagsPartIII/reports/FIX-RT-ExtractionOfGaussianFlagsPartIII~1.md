# FIX-RT-ExtractionOfGaussianFlagsPartIII~1

Repair of red-team round 1 (passes a and b). Pass a raised no finding, three small corrections and two format notes; pass b one finding (P2), three small corrections and one format note. Every item has a section below. Changed files: `packages/ExtractionOfGaussianFlagsPartIII/README.md`, `Suggested.lean` (docstring only), `sources.toml` (one locator and its version note). The supplier addition (`additions.json`, `additions/`) and `design/plan.json` are unchanged.

## RT-ExtractionOfGaussianFlagsPartIII~1b/F01 (P2) — applied

Old → new. 1.7 *Needs:* SamplingFromExpandingNets §1.1 → §§1.1 and 1.6; Dependencies of 1.7: ExtractionOfGaussianFlagsPartII §1.2 → §§1.2 and 4.15. 1.8 *Needs:* and Dependencies: SamplingFromExpandingNets §1.2 → §§1.1, 1.2 and 1.6. Dependencies of 2.16: HyperfiniteLengthCategoriesPartII §§2.7, … → §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12.

Verified. 1.7 assumes Gossip(V) (ExtractionOfGaussianFlagsPartII §4.15(c), at the head of its open pull request, e8ca096) and speaks of Port(c, V) and nets (SamplingFromExpandingNets §1.6(a), (c), head 095dbb5). The filed §7 lists "Part II §§2(d), 15(c)", that is §§1.2(d) and 4.15(c). The route of 1.8(b) uses the clock's q and d (SamplingFromExpandingNets §1.1) and "is a net", edge = avg E_X(gen_f) (§1.6(a)); the filed §8 lists "SEN §§1–2, 6". 2.16(a)–(b) use val and res (HyperfiniteLengthCategoriesPartII §2.6); the filed §16 lists "HLC-II §§6–8, 10–12". Each roadmap was already a supplier of an earlier section, so no new roadmap edge.

Pattern. I compared the filed *Needs* of all 17 sections, mapped to the ids of the suppliers' layers, with the README's *Needs* lines and Dependencies entries. These three were the only filed citations not carried. The filed "CATZeroSpaces §1.3, with the following general addition" of §3 is carried through the addition, which needs CATZeroSpaces §1.3, as the package report recorded. The same pattern, a notion used in a statement that the section's needs do not name, is repaired more widely under ~1a/C03 and ~1a/N02 below.

## RT-ExtractionOfGaussianFlagsPartIII~1a/C01 (small correction) — applied

Old → new. Scope list, "CATZeroSpaces §1.4." → "CATZeroSpaces §1.4 (the finite form of the third claim of 1.3(c) and of 1.3(d); the routes of 1.3 prove the residue-average forms directly)." The *Needs:* line of 1.3 keeps the section, because the filed §3 puts it there; the reviewer offered this smaller change as one of two.

Check of the new clause. §1.4(iii) for h² = 1 and hg = gh is E(gh) ≤ E(g) + E(h), the third claim of 1.3(c). In 1.3(d), γ({k}) = γ(∅)∘η_k = η_k, and γ({k} + j) = η_k∘η_j = η_j∘η_k, so the η_j commute pairwise and γ(J) is their product: on a finite J this is §1.4(iii). For J empty, both sides of 1.3(d) are 0 and e(x, x) = 0, which is the diagonal hypothesis of k = 0.

## RT-ExtractionOfGaussianFlagsPartIII~1a/C02, RT-ExtractionOfGaussianFlagsPartIII~1b/C03 (small correction) — applied differently

Old → new, in the Comparison of 1.3. "…exponent 2, clause (iv) of that section." → "…exponent 2, citing the section on the averaged quadrilateral inequality for translations, with real values, that ArithmeticTensorProductFormulaPartV adds at the end of CATZeroSpaces Layer 1; clause (iv) of CATZeroSpaces §1.4 is that inequality over any linearly ordered field."

What was applied. Both reviews are right that ArithmeticTensorProductFormulaPartV §4.1(a) cites its own addition, not this unit; the sentence now says so, as the filed §3 does ("written there as an addition to CATZeroSpaces"). The other section is named by its subject, not by its id, because both additions take the id 1.4 and the worker renumbers whichever merges second.

What was not applied. Both reviews make the rewrite of clause (iv) conditional: "when this unit is applied after the other". That condition does not hold. On main (f248789), CATZeroSpaces Layer 1 ends at §1.3. The section of ArithmeticTensorProductFormulaPartV exists only at the head of its open pull request, and the worker applies this unit to main as main is. Clause (iv) is a filed clause of the addition (§3: "for S a finite abelian group and the translations by a and b this reads …"), so it stays as filed while nothing on main states it. Nothing in it is false; both reviews agree. The maintainer note below describes the change a port makes if that section reaches main first. The id part of ~1b/C03 is settled under ~1a/N01.

## RT-ExtractionOfGaussianFlagsPartIII~1a/C03 (small correction) — applied differently

Old → new. HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 and HyperfiniteLengthCategoriesPartIV §§1.2–1.4 are added to the Dependencies entries of 1.2, 1.3, 1.5 and 2.16, and both roadmaps are named in the closing clauses of those *Needs:* lines.

Why not "1.2 and 2.10". Reached through the needs, 1.2 covers only 1.7 and 1.8. 1.3, 1.5 and 2.16 use flags of V but reach neither 1.2 nor 2.10: 1.3 needs no section of this roadmap, 1.5 none, and 2.16 only 1.1, which has no flags. Every other section that uses flags reaches 1.3 (1.4, 1.6–1.8, 2.10–2.15, 2.17), and 2.9 and 1.1 use none. So these four sections are where the entry goes. 2.10 reaches it through 1.3.

Same pattern. The distance d of flags (HyperfiniteLengthCategoriesPartVI §3.10) is used in the statements of 1.3(a), 1.5(b) and 2.16(b), and is now listed there. 1.5 also gets HyperfiniteLengthCategoriesPartVI §4.13 for mid, which its statement uses and its needs lacked. 2.16 gets HyperfiniteLengthCategoriesPartIII §4.15, the product Π that its route builds.

## RT-ExtractionOfGaussianFlagsPartIII~1a/N01 (format note) — not actionable in this package: the renumbering of a shared id is made by the worker for whichever addition merges second, and 1.4 is the only id the worker's check accepts today

The id 1.4 is main's next free id in CATZeroSpaces Layer 1 (main ends at §1.3). The worker refuses any other id. If the section of ArithmeticTensorProductFormulaPartV reaches main first, the worker renumbers this unit and makes the four citations of "CATZeroSpaces §1.4" and the Needs line of 1.3 follow. The two Lean docstrings in `additions/…lean` write "1.4", and the port updates them with the unit. I made no edit.

## RT-ExtractionOfGaussianFlagsPartIII~1a/N02 (format note) — applied differently

Applied. 2.15 now needs 2.11 (deck, Time, Lengths, left, right, past). 2.12 and 2.14 now need 2.9 (pad and act). 1.5, 1.6 and 1.7 list "the constant iterCap of the Conventions of ExtractionOfGaussianFlags" in their Dependencies entries, and their *Needs:* closing clauses name that roadmap. 2.11–2.15 and 2.17, which invoke (S1) or (S3), list HyperfiniteLengthCategoriesPartII §§2.6 and 5.14 (2.11: §5.14 only, as it uses (S1) alone).

Not applied. ExtractionOfGaussianFlags §2.5 stays in the Dependencies entry of 2.11. It is a filed citation (§11, "Part I §5"), and filed citations are carried. It is also a fair need. 2.11's statement assumes a charge, whose definition (1.8) quantifies ledgerD ≤ G, and the run theorem needs rounds ≤ iterCap. Those constants enter the family through §2.5(b), equipment at ledgerD with depth complete at iterCap, and the library file of §2.5 (X/BaseSpec.lean) declares both. This also answers pass b's question for the author.

## RT-ExtractionOfGaussianFlagsPartIII~1b/C01 (small correction) — applied

Old → new. Status of 1.7: "…(edge_nonneg, power_law); proved in the collection's Lean development." → "…(edge_nonneg, power_law); the statement before (a) proved in the collection's Lean development."

Verified: `power_law` in OAI26lib Current/Power.lean has the binder `dim : V.dim = 1` (OAI26lib, Current/Power.lean, line 28 of its extraction), so clause (a) is this roadmap's own, as the Conventions say. The other status lines with clauses "written here" (1.3, 1.6, 2.10) were already qualified.

## RT-ExtractionOfGaussianFlagsPartIII~1b/C02 (small correction) — applied

Old → new. "§13.2.4 (p. 358)" → "§13.2.4 (pp. 358–359)" in the Comparison of 2.17, in References and in the `locator` of OAI26TSF in `sources.toml`. Its `version_note` now records the running head of p. 359 and says that the Euclidean model is on p. 359.

Verified: OAI26TSF line 17868 (§13.2.4) and lines 17880–17885 (claims (1)–(2)) lie on p. 358. The page marker at line 17889 is followed by the running head "Finiteness of Tate–Shafarevich groups 359", and the Euclidean model begins at line 17891. The Scope and the other Comparison lines cite no page of §13.2.4.

## RT-ExtractionOfGaussianFlagsPartIII~1b/N01 (format note) — applied

Old → new. In the module docstring of `Suggested.lean`, the power-law bullet now ends "…`res(n)·edge ≤ 100·variance`; README 1.7(a) states the same for every object, without `dim V = 1`." The Summary, which states 1.7(a), is unchanged.

## Adversarial pass on the changed text

No statement of the roadmap changed. The pass covers the sentences that changed and the new needs edges.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scope: §1.4(iii) is the finite form of 1.3(c), third claim | S = {0, 1, 2} ⊂ ℝ, g = (0 1), h = (1 2), not commuting; unit square, the two flips | E(g) = E(h) = 2/3, E(gh) = 2 > 4/3 (needs hg = gh in both); square: E(gh) = 2 = 1 + 1 | the identification holds with the same hypotheses | none |
| Scope: §1.4(iii) is the finite form of 1.3(d) | J = {1, 2}: γ({1}) = η_1, γ({1, 2}) = η_1η_2 = η_2η_1; J = ∅ | E(η_1η_2) ≤ E(η_1) + E(η_2); J = ∅: E(1) = 0 = empty sum, and §1.4 needs D(x, x) = 0, true for e | holds | none |
| 1.3 Comparison: clause (iv) is the translation inequality of ATPF V's section over any ordered field | (ℤ/2)² corners of the unit square; ℤ/8 on the circle | E((1, 1)) = 2 ≤ E((1, 0)) + E((0, 1)) = 2 in both; ℤ/8: E(2) + E(0) = 2 ≤ 4E(1) = 8 − 4√2 ≈ 2.343 | same statement at K = ℝ | none |
| 1.7 status: the library's power_law is the statement before (a) | binders of power_law | `dim : V.dim = 1` present; 1.7(a) drops it | qualified | applied |
| 2.17 page locator | page markers 358 and 359 | §13.2.4 at line 17868 (p. 358); model at line 17891, after the head "… 359" | pp. 358–359 | applied |
| Needs edges added inside the roadmap | 2.12 ← 2.9, 2.14 ← 2.9, 2.15 ← 2.11 | 9 < 12, 9 < 14, 11 < 15: every new edge points to an earlier section of an earlier or the same layer | no cycle (section check: 0 findings) | applied |
| New supplier edges | HLC-III, HLC-IV, HLC-VI, HLC-II, EGF | each already a supplier of the roadmap and earlier in the merge order | depcheck 0 problems | applied |
| Suggested.lean docstring | generality of the stated headline | docstring: dim V = 1 plus the pointer to 1.7(a); README 1.7 and Summary: 1.7(a) for every object | agree | applied |

## Supplier citations of the changed sections

Changed sections: 1.2, 1.3, 1.5, 1.6, 1.7, 1.8 and 2.11–2.17 (*Needs:* lines, Dependencies entries, the Comparison of 1.3 and 2.17). The board designs of HyperfiniteLengthCategories and its Parts II, III, IV and VI and of ExtractionOfGaussianFlags were read under `packages/<Name>/design/README.md`. SamplingFromExpandingNets was read at 095dbb5 and ExtractionOfGaussianFlagsPartII at e8ca096, the heads of their open pull requests. ApproximateNashEquilibria was read on main. CATZeroSpaces §1.4 is this package's addition.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2, 1.7, 1.8 | SamplingFromExpandingNets §1.1 | yes | yes | clocks, q = 2^L, d = res q, 1 ≺ d (a) |
| 1.5, 1.8, 2.13, 2.17 | SamplingFromExpandingNets §1.2 | yes | yes | balanced maps (a); decks, write, cap, refreshing law, average over Bit (b) |
| 1.2, 1.6, 1.7, 1.8 | SamplingFromExpandingNets §1.6 | yes | yes | nets, variance, edge (a); Port(c, V) (c) |
| 1.3, 2.16 | SamplingFromExpandingNets §2.8 | yes | yes | display, gap inequalities (a), d² ≤ dim V within [0, 1] (d) |
| 1.3 | CATZeroSpaces §1.4 | yes, this package's unit | yes | finite form only; the route proves the residue forms (~1a/C01) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes, main | yes | one-sided sampling, values in [0, 1], strict log bound |
| 1.2, 1.5, 2.11, 2.13, 2.15, 2.16 | HyperfiniteLengthCategories §2.5 | yes, design | yes | transfer |
| 1.2, 1.7 | HyperfiniteLengthCategoriesPartII §1.1 | yes, design | yes | laws of ≤ₐ (b) |
| 1.3, 1.7, 1.8, 2.12, 2.13, 2.14, 2.15, 2.16, 2.17 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design | yes | R_G, val, res; res multiplicative on moderate elements (b); square roots (c) |
| 1.2, 2.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes, design | yes | internal approximations (b) |
| 2.16 | HyperfiniteLengthCategoriesPartII §3.8 | yes, design | yes | moderate bounds (c) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.10 | yes, design | yes | internal probabilities (b) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.11 | yes, design | yes | residue expectations (c), approximation (d) |
| 1.2, 1.3, 1.5, 1.6, 1.8, 2.11, 2.12, 2.13, 2.14, 2.15, 2.16, 2.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design | yes | small types (a), sums (b)–(c), averages and reindexing (d) |
| 1.3, 2.13 | HyperfiniteLengthCategoriesPartII §4.13 | yes, design | yes | exact telescoping (d), (e) |
| 1.8, 2.11, 2.12, 2.13, 2.14, 2.15, 2.17 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design | yes | Q_i, Slack_i, gaps (c)–(d): the facts (S1) and (S3) rest on |
| 1.2, 1.3, 1.5, 2.16 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, design | yes | length categories at a scale |
| 1.2, 1.3, 1.5, 2.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, design | yes | objects and dim |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, design | yes | hyperfinite products Π |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, design | yes | dim of a product over a small index (d) |
| 1.2, 1.3, 1.5, 2.16 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, design | yes | flags, "within [a, b]" |
| 1.2, 1.3, 1.5, 2.16 | HyperfiniteLengthCategoriesPartIV §1.3 | yes, design | yes | cutwise operations, const_a |
| 1.2, 1.3, 1.5, 2.16 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, design | yes | + and scale |
| 1.3, 1.5, 2.16 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, design | yes | d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) (b) |
| 2.16 | HyperfiniteLengthCategoriesPartVI §4.11 | yes, design | yes | d(pi x, pi y)² = Σ d(x_i, y_i)² (b) |
| 1.3, 1.5, 2.12, 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design | yes | pseudometric (a); mid, CN and two-pair bound (b); quadGap (c); Rect (d); tapes (e) |
| 1.5, 1.6, 1.7 | ExtractionOfGaussianFlags Conventions | yes, design | yes | iterCap = Slack_680000000 (table of constants) |
| 2.16, 2.17 | ExtractionOfGaussianFlags §2.4 | yes, design | yes | stacks, closure under powers (b) |
| 1.8, 2.11, 2.17 | ExtractionOfGaussianFlags §2.5 | yes, design | yes | NoPort (c); 2.11: equipment at ledgerD and iterCap (b), see ~1a/N02 |
| 1.6, 1.7, 2.12, 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes, head e8ca096 | yes | propagation (d), same hypotheses as the contract |
| 1.5, 1.6, 1.7, 1.8, 2.11, 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes, head e8ca096 | yes | Gossip (c), with n ≤ iterCap, as the contract states it |

Compared only, and unchanged except the wording of 1.3: ArithmeticTensorProductFormulaPartV §4.1(a) at the head of its open pull request cites "CATZeroSpaces §1.4", which at that head is the section "The averaged quadrilateral inequality", for a finite abelian group with real values.

## Checks

Elaboration of `Suggested.lean` (`lake env lean`, from the content checkout):

```text
packages/ExtractionOfGaussianFlagsPartIII/Suggested.lean:52:8: warning: declaration uses `sorry`
```

Binder check. I elaborated a scratch copy of the file with `#check @exists_sample_abs_sub_tsum_le` added before the closing `end`. The type printed is the recorded one in `signatures.md`, binder by binder: `{I J} [Fintype I] (P : PMF J)`, `P.support.Finite`, `{b : ℝ}`, `10 ≤ b`, `f : I → J → ℝ`, the bound on the support, `Real.log ↑(Fintype.card I) ≤ b`, `{n : ℕ}`, `b ^ 8 ≤ ↑n`, and the same conclusion. Nothing changed; the file has no section `variable`.

Dependency check:

```text
depcheck: 160 roadmaps, 842 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The worker's own checks, run locally: `depgraph.sign_problems` 0 and `additions.package_problems` 0. The README scans (`gates.scan_*`) report nothing beyond the no-import note, which applies to Lean files only. There were no gate failures to repair.

## For the maintainer

- **Shared id in CATZeroSpaces.** This unit and the section of ArithmeticTensorProductFormulaPartV's open pull request both take CATZeroSpaces §1.4. That roadmap is earlier in the merge order. If its section reaches main first, the worker renumbers this unit to §1.5 and its citations follow. Clause (iv) of this unit, and clause (v) for translations, would then restate that section over a general ordered field. At that port the body of (iv) can become one sentence: that section is the case of (ii) for translations, at K = ℝ. Nothing is false meanwhile.
- No Lean name, section id or clause letter of this roadmap changed. ExtractionOfGaussianFlagsPartIV's citations (§§1.1, 1.4, 1.8, 2.9–2.11, 2.15–2.17) are unaffected.
- Ownership against open pull requests was checked through the checkouts listed for SamplingFromExpandingNets, ExtractionOfGaussianFlagsPartII and ArithmeticTensorProductFormulaPartV. The rest of the ownership record of the package is unchanged.
- The head of ExtractionOfGaussianFlagsPartII is now e8ca096. Its §§1.2(d) and 4.15(c) still state what is used.

## Beyond the filed text

The new Dependencies entries: HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 4.15, HyperfiniteLengthCategoriesPartIV §§1.2–1.4 and HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13 where the filed needs do not list them; the constant iterCap of ExtractionOfGaussianFlags for 1.5–1.7; HyperfiniteLengthCategoriesPartII §§2.6 and 5.14 for 2.11–2.15 and 2.17; the own needs 2.12 ← 2.9, 2.14 ← 2.9 and 2.15 ← 2.11. Also the parenthetical on CATZeroSpaces §1.4 in Scope and the docstring pointer to 1.7(a). All are true and checked above.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2 The witness of a failed port | 1.2 | same; needs gain HLC-III and HLC-IV (~1a/C03) |
| §3 Energies along permutations | 1.3; the general addition is CATZeroSpaces §1.4 | same; the Comparison now says, as the filed text does, that ArithmeticTensorProductFormulaPartV writes its case as an addition to CATZeroSpaces; needs gain HLC-III, HLC-IV, HLC-VI §3.10 |
| §5 Draws and the lazy walk | 1.5 | same; needs gain HLC-III, HLC-IV, HLC-VI, iterCap of ExtractionOfGaussianFlags |
| §6 Trails | 1.6 | same; needs gain iterCap of ExtractionOfGaussianFlags |
| §7 The power law | 1.7 | same; the filed "Part II §15(c)" and the use of SEN §6 now carried (F01); status qualified (~1b/C01) |
| §8 Files and the charge | 1.8 | same; the filed "SEN §§1–2, 6" now carried in full (F01) |
| §11 The board and good runs | 2.11 | same; the filed "Part I §5" kept |
| §12 Stability | 2.12 | same; needs gain 2.9 |
| §13 Roads and drift | 2.13 | same |
| §14 The signal | 2.14 | same; needs gain 2.9 |
| §15 Moving blocks | 2.15 | corrected: F02 (FIX-DESIGN~2), carried as corrected; needs gain 2.11 |
| §16 Freezing on a stack | 2.16 | same; the filed "HLC-II §§6–8, 10–12" now carried in full (F01) |
| §17 Prints and the raw cube | 2.17 | same; page of the compared Euclidean model corrected (~1b/C02) |
| Known sources | References, `sources.toml` | same; §13.2.4 at pp. 358–359 |
