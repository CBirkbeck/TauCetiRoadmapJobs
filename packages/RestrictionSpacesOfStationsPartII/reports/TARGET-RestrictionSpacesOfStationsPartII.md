# Report: TARGET-RestrictionSpacesOfStationsPartII

Verdict **part-ii**, roadmap **RestrictionSpacesOfStationsPartII**, base **RestrictionSpacesOfStations**.
The brief is `packages/RestrictionSpacesOfStationsPartII/target.md`; the manifest is
`packages/RestrictionSpacesOfStationsPartII/sources.toml` (three keys, all certified, 0 problems
under `sources check`). No `needs-references.toml` request: every source cited could be read.

## What I read

- The whole filed text (`filed.md`, board issue #41561).
- Part I's submitted triage at the head of board pull request #42906: `target.md` and `sources.toml`
  of `packages/RestrictionSpacesOfStations`. It has verdict `design`; its C1 keeps Part I's filed
  ids, its C5 files additions A1–A3 into LinearFormsInLogarithms and ClassicalArithmeticCompletion,
  and its C6 renames house and trim.
- The issue texts (read-only, `gh issue view`) of every target that could cite or overlap this one:
  - RSS I and III–VI (#41560, #41562–#41565);
  - GLR I–V (#41566–#41569, #41571);
  - IARP I–V (#41808–#41812);
  - RSI I–VIII (#42327–#42334);
  - VFR I–III (#42191–#42193);
  - IWC I–II (#42777–#42778);
  - SFEN (#41558), SNM (#41572), OTM I–III (#41706–#41708), EGF I–VI (#42163–#42168);
  - LDTE I–II (#42586–#42587), ECE I–III (#41709, #42588, #42589), ECTP I–V (#42643–#42647);
  - AAV I–IV (#42677–#42680), ADAAV I–III (#42717–#42719), SSAAV I–III (#42739–#42741).
- The triage files of the suppliers on the board: HLC I–III (`packages/HyperfiniteLengthCategories*/target.md`)
  and PL III (`packages/PressureLawsAndTaggedPacketsPartIII/target.md`, with its `filed.md`).

## Searches (consolidation and duplication)

- **Board packages.** I searched every `packages/*/{filed,target}.md` for `RestrictionSpacesOfStations`,
  `RSS-II` and the restated library paths (`Rectangle/{Guards, …, Gauges}`, `Rebase/{Raw, Mount, Budget}`).
  - Hits are only mentions as consumer or homonym: APP III–IV, HLC I–III, PL III–V and X, SAR II.
  - No package restates a restated file.
- **Issue texts.** Eighteen targets cite `RestrictionSpacesOfStationsPartII` or `RSS-II`/`RSS II`
  with ids (target.md, Consumers). I extracted the ids with a regex and checked each against the
  filed sections and clause letters; all exist.
  - Library paths shared with other filings: RSS IV names `Rectangle/{Mode, TensorLift, Gauges}`
    as Part II's; RSI I locates `Rebase/Raw.lean` (onDouble) only; RSS III restates
    `Rebase/Budget.lean` lines 65–88, which is not the part restated here (lines 20–63).
- **Same words, other objects.**
  - GLR II §4(c)'s motor is "a market and a layout", another object.
  - SAR II's triage already records that its motor (§11) is not this family's.
  - PL-X's triage records its station and gauge(d) as homonyms.
- **Main and open roadmap pull requests** (`roadmaps grep -i --readme-only`):
  - `RestrictionSpacesOfStations`: no match.
  - `SectionPage|ColdPage|HotPage|FlightPage`: no match.
  - `rolling action`: no match.
  - `tensor lift|universal order`: only homonyms (DegreeTheory's universal order of degrees,
    FusionArithmeticAndLifting's marked tensor lifts, AccessibleTensorTowers, KatoEulerSystems).
  - `free bar`: only bar resolutions.
  - `station plate|printing of`: only printings of books.
- **Pinned libraries.**
  - Tau Ceti: `TensorLift|UniversalOrder|tensorUnit` hits only monoidal units in category theory.
  - Mathlib: same search, nothing. It has `Subring.mem_closure` (which *is* the filed definition of a
    tensor lift, G1) and `PadicComplex` (ℂ_[p], normed, algebraically closed, characteristic 0).

Conclusion: no merge (Parts III–VI and the other families cite or instantiate this part; none
states its objects) and no duplicate. Part I goes first and owns the vocabulary, so this is a Part II
on that base.

## Checks of the filed mathematics

**Sources.** Fetched through the service: M2 and M1 (`paper.pdf` at commit 25d68c0) and 31 library
files (Plates.lean in the manifest; the other 30 into a scratch manifest). I checked:

- **M2 locators** (OAI26TSF), with extraction lines:
  - 16.1.3 at line 21851, p. 438;
  - Definition 16.2 at 21834, p. 437;
  - Definition 16.3 at 21862, p. 438;
  - Example 16.7 at 21928, p. 439;
  - 16.1.5 and Definition 16.8 at 21940–21941, p. 440;
  - 16.1.6 at 21977, p. 440;
  - Definition 16.9 at 21989, p. 441;
  - Theorem 16.10 at 22020, p. 441, with its proof in §16.2 at 22103–22264, pp. 443–446.

  The running head at line 21840 reads "438", so printed pages equal positions.
- **M1 locators** (OAI26BSD), with extraction lines:
  - §3.4.1 at 2433, p. 50;
  - Definition 3.30 at 2480, p. 51;
  - Definitions 3.31–3.33 at 2509–2532, p. 52;
  - Theorem 3.34 at 2555, p. 53, with its proof at 2569–2593;
  - Definition 3.35 at 2606, p. 54;
  - §3.4.4 at 2808, pp. 58–59;
  - Definition 3.81 at 5155, p. 104;
  - Definition 4.13 at 6041, p. 122;
  - Theorem 4.14 at 6062, p. 123.

  The running heads at lines 2410–6109 equal the positions.
- **The filed comparisons agree with the text:**
  - the cost n⁻¹ log⁺ max ‖τ(M)‖_∞ (Definition 16.2), and the comparison through B = (τ(ω_i)) with
    n⁻¹ log(‖B‖‖B⁻¹‖), after Definition 16.2 and in the proof of M1 Theorem 3.34 (line 2571);
  - the section axioms of 16.1.3 and the degree formula deg S[w] = wν + Δ, −μν ≤ Δ ≤ Ctν log(2/λ);
  - the depths 2tR_p/a and tℓ/a and the slack tℓ/a, or zero with the ratio option (Definition 16.9);
  - the first rule and the loss zν of Theorem 16.10;
  - the node length tt′p^(−d) log p ∫ dlog s/s (Example 16.7). It equals s.t·ν_t·log p when
    t.a = p^k·s.a and t.b = p^k·s.b, which is LensPage (3);
  - the bridge depth (t − w) log p/(Pb) (M1 Definition 4.13) and the high lens of thickness w + t/P
    (M1 Theorem 4.14);
  - the Frobenius relabelling of the branch actions (16.1.5);
  - the tensor-unit multipliers and the binomial step of M1 §3.4.4 (lines 2864–2929).
- **Library line ranges.** Every filed Source range encloses its declarations. Extraction line =
  file line + 4. Examples:
  - Guards 13–93 runs from `gaps_mid`:13 to `Dyad`:92;
  - Plates 17–273 runs from `Params.Passports`:18 to `Flies`:272;
  - HotPage 48–137 runs from the class `HotPage` at file line 48 to the end of its last field,
    `dim_changeY_mass`, at file line 137;
  - Mount 17–125 runs from `drip`:18 to `wrap_crop`:124;
  - Budget 20–63 runs from `OkB.mul`:20 to `d_small`:63.

  The table of declarations per section is C2 of the brief.
- **Definitions compared with the filed statements:**
  - `Printing`: 27 operations; `legal_vx`…`legal_arc` are 26 families, all but permit;
  - `TensorLift`, `UniversalOrder`, `TensorUnit` and `Gauges` (correct, sep_surj);
  - the `Manifest` definitions. `Params.OK`/`Params.Full` unfold to Part I's `NF.OK`/`NF.Full`, and
    `Params.ht`/`price` are `NF.ht`/`NF.price` divided by n (C5, C6);
  - HotPage (19)–(23), TrayPage (7), and LensPage (3), (6), (7), (10);
  - `Mode.lean`, whose lattice-mode structure is named `Gauge` (C6).
- **Clause count.** The nine pages have 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98 clauses, as
  filed.

**T1 routes checked by hand:**

- **§1(b)–(c).**
  - u < of(bar), from 1 ≺_v(u) bar and bar moderate at r.
  - Each scale is the mid of a strictly ordered pair, whose two ≺ relations come from HLC II §4(b).
  - Live slots: b ≤ 2a < slotCap, which lies above every standard power of v(u).
  - μ = t·log(b/a) ≤ t·log 2 ≤ t ≤ slotCap ≺ floorWide.
- **§2(c)–(d).**
  - Pass is closed under + because 1/n is tiny at v(sharp), as T⁴ ≺ n. It composes by
    x + ht(AB) ≤ x + ht B + ht A ≲ y + ht A ≲ w.
  - price(scalar c⁻¹) ≤ home(c)/n, with c clearing c⁻¹·1.
  - home(m) = log m for m ≥ 1 and 0 = log 0.
  - The fare/step bounds give 0 ≤ fare(step) − x ≤ log p/n. This is tiny at sharp, and so at
    G ≤ sharp, because log p is u-moderate and n lies above every standard power of v(sharp).
- **§3(b).** From Part I §4(a): [K:ℚ] = e^(log[K:ℚ]), and 2 ≤ e gives the second bound. The row sums
  of σ(A) are at most e^(rowHt A) (Part I §1(a)), which gives the third with 2·surcharge.
- **§4(c).** den₂ is a free sub-bar of red₂(p, v(x)), both of length 2B, so the quotient is free with
  the difference of masses (Part I §10(d)). Vy = crop(V₂, B/2, B), where 3B/2 ≤ 2B. B > 0 because bar
  is G-moderate and not tiny.
- **§5(b)–(c).**
  - Part I §9(a) and §10(f) give (b).
  - For (c), Im_b(Y) = Ker_(B−b)(Y) for 0 ≤ b ≤ B, and the cases b < 0 and b > B are trivial.
  - Equal bars are necessary: multiplication by p from ℤ/p² to ℤ/p³ is injective, but not modulo p.
- **§6(b)–(c).** ⌈min(nt, k)⌉ = min(⌈nt⌉, k) for an integer k. notch(s, i) = s when ⌈nt⌉ ≤ i. μ of
  notch(s, 0) is at most log 2/n, which is tiny at G.
- **§13 (booked).** natMat is OK, and htB of a product is at most the sum, with ht(natMat N) ≤ logSize N
  and logSize ≥ 0.
- **§16(b).** For plain sheets den = ⊥. Then ColdPage (1) with SectionPage (2) at the width μ_s
  (§1(c)), and §4(c).
- **§17(a)–(c).** From §6(c) and HotPage (2), (3) and (15).
- **§18(a), G1.** `Subring.mem_closure` is the filed definition word for word. `Subring.one_mem`,
  `mul_mem`, `prod_mem`, `add_mem` and `neg_mem` are checked at the pin.
- **§20(a).** Immediate from the definitions.
- **§20(b), G2.** I reran the filed route with a bar of length B′ ≥ 2B:
  - Ker_t(X) = Im_(B′−t)(X) ≤ Im_B(X) ≤ S for 0 ≤ t ≤ B;
  - so the depth of S ∩ U is t·m on [0, B];
  - and ρ_t D ⊓ ker π = ρ_B D;
  - so dim ρ_t(πD) = (B − t)·m, and Part I §9(d) applies.

  The crop projection is a wrap because Im_B ≤ Im_(B/2) for B ≥ 0.

**Supplier ids checked against the supplier triages.**

- HLC II:
  - §4(b), mid with the strict orders;
  - §6(a)–(b);
  - §7(d), small types testable;
  - §12, residue sums;
  - §2(b)–(d), of and v.
- HLC III:
  - §9(c), which defines D for subobjects;
  - §9(d), hull;
  - §10(a), descending maps;
  - §12(a), maps with ⟨f, g⟩, f × g and copair;
  - §12(c), rank–nullity;
  - §14(a);
  - §§15–16.
- PL III: diffLog, Frobenius at v and Frob_v are in its filed Notation, and its triage's T6 (§6)
  takes them as "definitions as filed". §6(a) is the existence of a Frobenius for Galois K.
- Part I: §§1(a), 4(a), 5(a), 6(a), 6(c), 7(c), 7(d), 8(b)–(e), 9(a), 9(d), 10(d), 10(f), 11,
  17(a) and 18(a) are all in Part I's filed text.

**In-roadmap order.** A scratch scan of the filed sections for bare § citations of later sections
found only §4(c) → §5(b) (C7). The other hits were layer headings and M2's §16.1.x.

## Why the verdict and the bindings

- **part-ii.** The same family, the same direction, Part I first. The board's convention gives Part I
  as the Base.
- **C1.** Eighteen targets already cite the filed ids, among them the numbered page clauses.
- **C5.** The principle that another roadmap's objects are imported, never planned again. Part I
  §5(a) owns mat, OK, Full and home, and the library itself defines them here only as abbreviations.
- **C6.** Collisions found while reading. "res" is both the residue and the cold restriction, and
  "slice" is both the radial slice and the crop projection. "ht" is both Part I §5(a)'s and the
  normalised one here. B is both res(bar) and a matrix, as in "CheapB A, CheapB B" of §9(4). "n" is
  both a mode and the parameter (§10). "q" is both the prime and the exponent (§12).
- **G1, G2.** Principle 3. G1 identifies the filed definition with a Mathlib object and gives the
  closure under + and −, which the filing does not state. G2 is the filed lemma for bars of any length
  ≥ 2B, by the same route.
- **C9.** Only §18(a) and G1 are statable at the pins without HLC I–III and Part I.

## Suspicious text

None. The filed text and the sibling issues contain no instruction to the agent.

## Not done

- Nothing was built or elaborated. No Lean was run, as the brief requires for a triage.
- Of the library's pages I read the declarations named above, not every clause of DigitPage,
  ColdPage and FlightPage. The design checks those against the filed statements.
