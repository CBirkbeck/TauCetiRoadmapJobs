# FIX-DESIGN-ActivationOfProjectedProductsPartIV~3

This round repairs the design (`packages/ActivationOfProjectedProductsPartIV/design/README.md`, `design/plan.json`, `sources.toml`) after the review REV-DESIGN-ActivationOfProjectedProductsPartIV~2. That review has one finding, F01 (P2), which its summary also calls R01. It also has four small corrections (C01–C04) and no format note. I applied F01, C01, C03 and C04. C02 cannot be applied yet, and the correction itself says so; the reason is under "Small corrections" below.

## F01 (P2) — applied

Seven lines cited ActivationOfProjectedProductsPartIII by bare ids. They now carry the sign:
- the *Needs:* lines of 1.2, 2.4, 2.5, 2.6 and 2.8;
- the Dependencies paragraphs of Layers 1 and 2.

"ActivationOfProjectedProductsPartIII 3.15" → "ActivationOfProjectedProductsPartIII §3.15", and "… 3.16" → "… §3.16". On 1.2 and 2.5 the citation now reads "§§2.18 and 3.15" (C01). The plan's prerequisites were already signed.

Evidence:
- Before the edit, the section check read no ActivationOfProjectedProductsPartIII head.
- After it, the check reads "ActivationOfProjectedProductsPartIII (#8480 at 872a870)" and reports 0 findings.
- At that head, §3.15 and §3.16 state what these sections use:
  - §3.15: fences and their sides, the west fence, cages, ignite, flash, spawn_s and emit_e, the hydro class with the laws blank and earn, and (a), a cage on every family of windows.
  - §3.16(a): E_r of fin(v) is a hydro engine for every prime p, field K and ring map v : K → ℂ_p.
- The rows R(S, L) used by 2.4 are in Part III's Conventions under "The rows of the library".

Pattern: I grepped the README and the plan for every "ActivationOfProjectedProductsPartIII <digit>". No unsigned citation is left.

## Small corrections

- **C01 — applied.** I read ActivationOfProjectedProductsPartII at board head d5ed447: its §4.14(d) is one sentence citing ActivationOfProjectedProductsPartIII §2.18. Part III §2.18 at #8480 defines chunks, Wet with its scalar and matrix cases, payoff(R, q) and fleets with payoff(R, q, h). I made these changes:
  - **Conventions.** "Fleets" now cites "ActivationOfProjectedProductsPartIII §2.18 (cited as §4.14(d) of ActivationOfProjectedProductsPartII)". In "The family", §2.18 is added to the sections used, with a sentence saying it has no number in the family's numbering.
  - **Summary.** The supplier clause now gives fleets to Part III.
  - **3.9(c).** A facet's chunk cites Part III §2.18.
  - **Needs lines.**
    - 1.1: "ActivationOfProjectedProductsPartII 4.14" → "ActivationOfProjectedProductsPartIII §2.18". 1.1 uses nothing else of Part II §4.14.
    - 3.9 and 3.13: §2.18 added.
    - Pattern: 1.2 and 2.5 also state with fleets (1.2(a)(iii)) and with Wet and payoffs (Amplifies in 2.5), so §2.18 is added there too.
    - The Dependencies paragraphs of Layers 1–3 follow these changes.
  - **Scope.** §2.18 now owns chunks, fleets, Wet and payoffs.
  - **Supplier contracts.** The §4.14(d) item under Part II is replaced by a sentence saying it cites Part III §2.18. Under Part III there is a new §2.18 item that states the contract, including the homogeneity of Wet that 3.13 uses.
  - **plan.json.** The prerequisites of 1.1a, 1.2a, 2.5a, 3.9 and 3.13a, the hypothesis of 1.1a and the supplier list follow the README.
- **C02 — not applied: its own condition is not met.** ActivationOfProjectedProductsPartII has no roadmap pull request. `roadmaps resolve` reports "no roadmap ActivationOfProjectedProductsPartII on main or in an open pull request". I signed every "ActivationOfProjectedProductsPartII 4.14" on a scratch copy and ran the section check. It returned five `UNRESOLVED: … ActivationOfProjectedProductsPartII §4.14: no roadmap has that name` lines, for the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14. So these citations stay bare, as the correction itself asks, until that roadmap can be read by name.
- **C03 — applied.** Changes in the README:
  - **Summary.** The every-prime sentence now asks for a good beacon at a beat b with input depths satisfying 2b ≤ dep(i)·m_i ≤ (log p)/p. It adds that a wire has such a depth exactly when 2bp ≤ log p, which the beat log 2/8 meets only for p ≤ 13.
  - **4.16(a).** It defines "admissible for p" and gives the existence criterion, per wire and for a good tint.
  - **4.18(b).** "a good beacon at an admissible beat" → "every b and dep admissible for p (4.16(a)), every good beacon at beat b".
  - **Layer 4 introduction.** It names the condition.
  - **New Check in 4.16, "Which beats are admissible".**

  plan.json mirrors these: the 4.16 statement, the 4.18 statement and one new test.
- **C04 — applied.** I read the page in the manuscript. The running head "212 Finiteness of Tate–Shafarevich groups" is at OAI26TSF line 10528; d = sp/a is at line 10566; the integration over (a, pa) is at line 10574. The locators of 4.16(a) and 4.17 now read "§8.6.2, pp. 207 and 212". For the same pattern I added "the copy distance sp/a on p. 212" to the References entry and to the `sources.toml` locator. `version_note` now lists p. 212 among the pages checked.

## Checks

Dependency check, on the final README:

```
candidate: ActivationOfProjectedProductsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProductsPartIII of ActivationOfProjectedProductsPartIV is not in the merge order; it must be inserted before ActivationOfProjectedProductsPartIV
depcheck: 120 roadmaps, 546 edges, 0 problem(s)
```

- There is no UPWARD or CYCLE line.
- The unedited README gives the same totals against the same corpus.
- One earlier run of the edited README printed 121 roadmaps and 559 edges. The open-pull-request index was refreshed between runs (19:49 → 20:05), so the corpus differed.

Section check, on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartIII (#8480 at 872a870); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 721a307d2d76 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

ActivationOfProjectedProductsPartIII is now in the list of heads read. That is F01.

Other checks:
- **Plan validator.** `validate_plan` returns `[]`. The plan has 4 layers, 29 targets, 35 tests (one added, for C03) and 0 gaps. It still serialises as `indent=1` with no trailing newline.
- **`roadmaps resolve`.** It lists only "ActivationOfProjectedProductsPartII §4.14", which is a board design (C02), and no Lean name found nowhere.
- **Lean.** A design has no `Suggested.lean`, so no `#check` step was run.
- **Ownership.** I added no construction. Chunks and fleets are cited to their owner, ActivationOfProjectedProductsPartIII §2.18, which is an open roadmap.

## Adversarial pass (changed statements)

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(a)(iii) against Part III §3.15 emit | entry (k, (r, l)), kept pairs | kept(j; s, t) iff s = x_k(i, l), t = y_k(r, i); chord = Σ_i w(x_k(i, l))·w(y_k(r, i)) = emit_(k,(r,l))(w) of §3.15 (Σ_i w(x_ij)·w(y_ri), j the lane) | agrees | F01 (sign only) |
| 2.6(e) against §3.15(a) | windows D(s) | §3.15(a): every family of windows has a cage | covers the use | F01 |
| 2.8(c) against §3.16(a) | K a number field, v : K → ℂ_p | §3.16(a) holds for every field K and every prime p | covers the use | F01 |
| 1.1 Check, scalar chunk, against §2.18 | (1, 1, 1), q = 1/100, R(x) = 1, R(y) = 25 and 24 | 1 ≤ 4·0.01·25 = 1; payoff 0.8, credit 1.6 at h = 2; at R(y) = 24 the scalar case fails (0.96 < 1), and the matrix case does too (n = 1 > q²·l = 10⁻⁴) | true | C01 |
| 1.1 Check, slots force inputs | Wet of §2.18 | Wet asks R(s) > 0 for every slot | true | C01 |
| 3.13 route, Wet under division by c_i | t = 1/c_i > 0 | §2.18 Checks: Wet(tR, q) ⇔ Wet(R, q) in both cases | true | C01 |
| 3.9(c), Wet of a facet | q ≤ 10⁻⁶ from a good tint | 0 < q ≤ 1/100 as §2.18 asks | true | C01 |
| 4.16(a), existence of admissible depths | good tint (minima > 0); a wire; no wires; δ ≤ 0 | a wire needs 2b/minima(i) ≤ dep(i) ≤ log p/(p·minima(i)), so 2bp ≤ log p; dep(i) = 2b/minima(i) then works; with no wires, depths exist vacuously; with δ ≤ 0 a Y-wire has none | stated per wire, for a good tint | C03 |
| Summary and new Check, beat log 2/8 | p = 2, 3, 5, 7, 11, 13, 17 | p·log 2/4 against log p: 0.346574 ≤ 0.693147; 0.519860 ≤ 1.098612; 0.866434 ≤ 1.609438; 1.213008 ≤ 1.945910; 1.906155 ≤ 2.397895; 2.252728 ≤ 2.564949; 2.945876 > 2.833213; the derivative log 2/4 − 1/p > 0 for p > 5.77 | only p ≤ 13 | C03 |
| Summary at p = 2 | b = log 2/8, dep(i) = 2b/minima(i) | 2b ≤ dep·m = 2b = 0.173287 ≤ log 2/2 = 0.346574 | consistent with 4.16 | none |
| New Check, the manuscript's beat | b = log p/(2p²); p = 3 | 2bp = log p/p ≤ log p; at 3, 0.366204 ≤ 1.098612 | true | C03 |
| 4.18(b), restated | against 4.17(f) and 4.18(a) | the same b, dep and beacon quantifiers | agrees | C03 |
| 4.16(a), 4.17 locators | OAI26TSF p. 207 (line 10308: s = log p/(2p²)); p. 212 (lines 10528, 10566, 10574) | dep(i) = p·b/minima(i) is d = sp/a with a = minima(i), the lower end of band_p(i) | located | C04 |

## Maintainer notes

- **Ids.** No id of this roadmap changed. ActivationOfProjectedProductsPartV cites §§1.1(d), 1.2(a), 2.8(b), 3.9(d), (e), 3.10(a), (b), 3.11, 3.13(b), 4.14(a), (b), (c), 4.16 and 4.17, and all keep their subjects.
- **4.16(a) and 4.18(b).** The changes name and state hypotheses that 4.17(f) already had. No statement became stronger or weaker.
- **Merge order.** This roadmap now cites ActivationOfProjectedProductsPartIII §2.18 as well. That changes nothing about the order: Part III was already a supplier, and the dependency check's note says Part III must come before this roadmap.
- **ActivationOfProjectedProductsPartII.** Its citations stay bare until that roadmap has a pull request (C02). Once it does, write "ActivationOfProjectedProductsPartII §4.14" on the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14 and in the Dependencies of Layers 3 and 4.

## Untrusted text

Nothing I read asked me to run a command, change files, contact a service or change how I work. That covers the review, the sibling READMEs at #8480 and at board head d5ed447, and the manuscript extraction.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Notation, Owned elsewhere | Conventions ("The family", "Fleets"); Scope; supplier contracts | Moved. The filed "Part II §14(a), (c)–(e)" is kept for (a), (c) and (e). The filed Part II §14(d) follows its text to ActivationOfProjectedProductsPartIII §2.18, where the board placed the definitions; Part II's §4.14(d) now cites that section (C01). |
| Why it matters (end goal) | Summary | Reworded. The every-prime clause of the radar now carries the admissibility condition (C03). The end goal is unchanged. |
| §1 Stencils, desks, Full and Ask, the bank class | 1.1 | Moved. The filed Needs "Part II §14(d)" follows the text to ActivationOfProjectedProductsPartIII §2.18 (C01). |
| §2 Chords and products that miss a window | 1.2 | Same. The filed "Part III §15" is now written with its sign, as §3.15 (F01); §2.18 is added (see below). |
| §4 Stages, reaches and the midpoint step | 2.4 | Same. The citation of Part III §3.15 for the rows now carries its sign (F01). |
| §5 Dials and amplification | 2.5 | Same. The filed "Part III §15" is signed (F01); §2.18 is added. |
| §6 Reels, tunes and rigs | 2.6 | Same. The filed "Part III §15(a)" is cited as §3.15 with its sign (F01). |
| §8 Banks from scenes | 2.8 | Same. The filed "Part III §16" is signed (F01). |
| §9 Tints, spots, facets, prisms and light | 3.9 | Moved. The filed "Part II §14(d)" for chunks follows the text to ActivationOfProjectedProductsPartIII §2.18. Part II §4.14 stays for (a) and (c) (C01). |
| §13 Beacons and the shine theorem | 3.13 | Same. §2.18 is added to the needs line. |
| §16 Cabins, shields and the radar statement | 4.16 | Same. The filed statement is unchanged. The design's clause (a) gains the name "admissible for p" and a Check (C03), and its manuscript locator is corrected (C04). |
| §17 The radar theorem | 4.17 | Same. Locator only (C04). |

## Beyond the filed text

- ActivationOfProjectedProductsPartIII §2.18 is cited on the needs lines of 1.2, 2.5 and 3.13 (C01, pattern), and has its own item under the supplier contracts.
- 4.16(a) has the term "admissible for p" with its existence criterion, and 4.16 has the Check "Which beats are admissible" (C03).

## Doubts about the filed text

None.
