Verdict: part-ii
Name: ExtractionOfGaussianFlagsPartV
Base: ExtractionOfGaussianFlags
Owner: none

# Extraction of Gaussian flags, Part V: tables of permutations as short gate words, ranks of random 0/1 maps on semistable families, the calculus of ensembles of flags, and one-step Gaussian expansions

This triages board issue #42167. The filed text (`packages/ExtractionOfGaussianFlagsPartV/filed.md`) is
the specification, and the design reads all of it. This brief gives the verdict and binds the design
to conventions C1–C9 and to the general statements G1–G2 below. The report
(`reports/TARGET-ExtractionOfGaussianFlagsPartV.md`) records the searches and the checks.

The most important items:

- **Verdict.** `part-ii` on ExtractionOfGaussianFlags. This is Part V of the six-part family filed as
  #42163–#42168, and the board's convention for family parts is `part-ii` on Part I. It proves no
  headline. It supplies tools to Part VI, its only consumer.
- **No merge.** ControlledPermutationNetworks (design #42691) owns the general gate theory. Its own
  triage assigns the collection's padded, relabelled and internal forms (filed §§1–4) to this part.
  ExtractionOfGaussianFlagsPartIV §12 (Shoal) and filed §12 here (Wall) are two instances of one
  addition to ContinuousRankLatticesAndFiltrationsPartIII. Neither instance restates the other.
- **C2, the direction of supply.** The filed inputs are Part I §§2, 7(d), 7(g) and "the quotient
  addition written in Part IV §12". That addition belongs to ContinuousRankLatticesAndFiltrationsPartIII,
  so this part's Needs lines cite that roadmap and never Part IV. Parts II–IV are not suppliers.
- **A1.** One addition is asked of a roadmap on main: a finite Lindeberg replacement inequality for
  martingale differences with deterministic conditional variances, in RandomMatrices §2.5. It is on
  no route. No library or roadmap states it (report).
- **G1, G2.** These are the standard forms of the profile lemma (§5) and of the rank of a random 0/1
  map (§7). Both are statable at the pins and give `Suggested.lean` real content, since nothing in
  Layers 3–4's hyperfinite vocabulary exists at the pins.

## Scope

**The family.** ExtractionOfGaussianFlags is a family of six parts. This target is Part V.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | ExtractionOfGaussianFlags | #42163 (design #43145) | vertical arrows, stacks, recipients, ray certificates; the extraction theorem stated (§8); the stackable test (§§9(e), 14(e)) |
| II | ExtractionOfGaussianFlagsPartII | #42164 (design #43177) | tight sectors, lattice iteration, the vertical channel; Writes, Gossip, Carries |
| III | ExtractionOfGaussianFlagsPartIII | #42165 | from a failed Poincaré inequality to a raw cube |
| IV | ExtractionOfGaussianFlagsPartIV | #42166 (claimed) | from a raw cube to a located cube; the first half (its §20) |
| V | ExtractionOfGaussianFlagsPartV | #42167 (this) | permutation menus, random 0/1 maps, the calculus of rays, Gaussian heat steps |
| VI | ExtractionOfGaussianFlagsPartVI | #42168 | from a located cube to the ray certificate; the second half (its §16(c)); the extraction theorem (its §17) |

**Why `part-ii`, and not a duplicate.** I searched main, the 82 open roadmap pull requests, the
board's targets and designs, and both pinned libraries, by mathematical object (report,
"Searches"). Nothing owns these objects:

- semistable families of subobjects, or the rank of a random 0/1 map on them;
- the profile lemma, codecs, or leakage through a map into a sector;
- ensembles of flags, with their nearness, calibrated systems, beams and waves;
- walls of cuts, cables, glasses, ladders, trays, projectors or keyed families of rays;
- the squared-hinge expansions of §24;
- the martingale replacement inequality of A1.

The part continues the family in its own direction: Part VI consumes it. It is not a new roadmap.

**No merge.** I compared the target with every open target and design on the board.

- *ControlledPermutationNetworks* (design #42691; CPN below) states the general statements that
  Layer 1 applies:
  - CPN §5(e)–(f): additive factorisations, kept and respected partitions;
  - CPN §8(a)–(c): decoders, tables, and one fixed gate sequence for D ⊔ I.

  CPN's triage (Scope, Boundaries; Consumers) says that the collection's forms belong to this part:
  factorisations padded to 2n and 4n layers, the length 4n(m + 1)(2m + 1), the relabelling into a
  larger bit set, and the transfer to internal sets. This part cites CPN for the general statements.
  It is a consumer, not a second owner. See C3.
- *ExtractionOfGaussianFlagsPartIV* (#42166): its §12 builds Shoal(V, I, m), the cut arrays of one
  object modulo pebble-small leakage. Filed §12 here builds Wall(E, p), the cuts of an ensemble of
  objects modulo p-tiny leakage, normalised by mass. Both are instances of the quotient of an
  isotone valuation by a convex subgroup, which Part IV §12 asks
  ContinuousRankLatticesAndFiltrationsPartIII to add after its §3.3. Their settings differ: one
  object against an ensemble, and different thresholds. Neither restates the other, and both cite
  the addition (C2).
- *ExtractionOfGaussianFlagsPartIII* (#42165): its Conventions average d² of flags over a testable
  type and prove D(x, z) ≤ 2D(x, y) + 2D(y, z) (its §10). Filed §11(c) proves the same inequality for
  rays of an ensemble, normalised by mass. This is one pointwise inequality averaged in two settings.
  It is not a shared theory, and Part III is not a supplier (C2).
- *HyperfiniteLengthCategories I–IV, VI* (designs #42849, #42868, #42875, #42876, #42895) supply the
  vocabulary and restate none of this part's files. HyperfiniteLengthCategoriesPartVI §13(e) owns
  packets, tapes, menus, sew, align, preserves, pure and himage. Patches, implant, echo and
  Scripts are defined here (filed §4).
- *SamplingFromExpandingNetsPartII* (#42911) has its own rays, opposed pairs, spins and waves. Its
  triage records them as homonyms of these (C8).
- *SimultaneousFeasibilityOfPricesPartIII* and *ActivationOfProjectedProductsPartIV* name "codec"
  and "glass" only as homonyms.

**What this part owns.** Twenty-four filed sections in four layers, and a closing comparison (filed
§25). The filed layer names use library folder names (Lookup, Dither, Lab). The design names layers
and sections by their mathematics (C7). Recommended titles:

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. Tables of permutations as short gate words | 1 | Additive factorisations of families of permutations, padded; keeping and respecting a map | T1 |
| | 2 | Decoders; tables of permutations as words of gate families | T1 |
| | 3 | One short gate list for a finite menu of bit permutations inside a larger bit set | T1 |
| | 4 | Internal menus: patches, implants, echoes and the scripts theorem | T1 |
| 2. Ranks of random 0/1 maps on semistable families | 5 | Tilts and a lower bound for two-index profiles | T1 |
| | 6 | Rows, columns and toggled corners of a 0/1 matrix of maps | T1 |
| | 7 | Semistable families of subobjects; the expected rank and cost of a random 0/1 map | T1 |
| | 8 | Leakage through a map into a sector object | T1 |
| | 9 | Carrying a sector family through a 0/1 map with small damage (codecs) | T1 |
| 3. Ensembles of flags: nearness, calibration, walls and transport | 10 | Ensembles, cuts and rays; statistics; nearness and mildness | definitions |
| | 11 | Metric laws, nearness and chains of rays | T1 |
| | 12 | Cuts modulo p-tiny leakage (the wall); ports in a modular lattice | T1 |
| | 13 | Opposed pairs, calibrated systems and beams | T1 |
| | 14 | Rescoring rays by curves; whole rays | T1 |
| | 15 | Integral rays as sums of unit steps; literal bits | T1 |
| | 16 | Scores, folds, Horn implications and waves | T1 |
| | 17 | Constant ensembles and pullbacks by internal permutations | T1 |
| | 18 | Relations between the cuts of two ensembles at two scales (cables, wires, twins) | T1 |
| | 19 | Parses and length-preserving maps of cuts (glasses) | T1 |
| | 20 | Costs along a cable; ladders and flag transfers | T1 |
| | 21 | Sector families of an ensemble (trays) and slices of a wave | T1 |
| | 22 | Codecs on a tray (projectors) | T1 |
| | 23 | Families of rays keyed by a menu; invariance under scripted words | T1 |
| 4. One-step Gaussian expansions | 24 | Second-order expansions of x ↦ E max(sZ + x, 0)² and the heat step | T1 |
| — | 25 | Differences from the manuscripts | comparison |

**Boundaries.**

- *Imported by name and section, never restated:*
  - HyperfiniteLengthCategories I–IV and VI (the table under Suppliers);
  - Part I §2 (owe and tail of the standard Gaussian) and §7(d), (g) (literals, apart, bad, flag
    transfer, residue integrals at two scales);
  - CPN §§1(d)–(e), 2(c), 4, 5(a), (e), (f), 7, 8(a)–(c);
  - ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1–3.3, with its two pending additions
    (Suppliers);
  - StandardDistributions §1.10;
  - RandomMatrices §0.1.
- *Not here:* the use of these tools, which is Part VI's: its §§3–15 and the second half.
- *Compared only, on no Needs line* (C6):
  - RandomMatrices §10.1 (§7);
  - ContinuousRankLatticesAndFiltrationsPartII §4.5 (§13);
  - Tau Ceti's independent Lindeberg replacement (§24, A1);
  - the manuscripts (§25).

### Conventions binding on the design

**C1. Section ids.** Each filed section number becomes the minor id, with the layer as the major
id: 1.1–1.4, 2.5–2.9, 3.10–3.23 and 4.24. Every clause letter is kept. Suppliers' ids are cited as
the suppliers number them, for example CPN §5(f)(i)–(ii) and Part I §7(g)(i). This is the
convention of the triaged sibling ExtractionOfGaussianFlagsPartII. Filed §25 becomes a closing section "Differences from the
manuscripts" with no id. ExtractionOfGaussianFlagsPartVI (#42168) is the only filed target that
cites this part. It uses the filed ids below, and each exists in the filed text:

| Ids cited by Part VI | Clauses |
| --- | --- |
| §§4, 5, 9 | — |
| §§10–22, each section | 11(a), 11(d), 11(e), 11(g), 13(b), 14(a), 16(b), 19(a), 20(b), 20(d), 21(b), 22(b), 22(c) |
| §23 | 23(b) |
| §24, and "§24's addition to RandomMatrices §2.5" | — |

**C2. Direction of supply.** Suppliers: Part I, CPN, HyperfiniteLengthCategories I–IV and VI,
ContinuousRankLatticesAndFiltrationsPartIII, StandardDistributions and RandomMatrices.

- The filed "Part IV §12" stands for the CRLF-III addition, "The quotient of an isotone valuation
  with values in an ordered abelian group".
- The Needs line of §12 therefore cites ContinuousRankLatticesAndFiltrationsPartIII §§2.1,
  3.1–3.3, together with two pending additions to it, each named by roadmap and title until it
  has an id there:
  - the Γ-reading of its Conventions, requested by HyperfiniteLengthCategoriesPartIII (C4 of its
    triage);
  - the convex-subgroup quotient, requested by ExtractionOfGaussianFlagsPartIV §12.
- This part files no third request. Prose may say that Part IV writes the second addition.
- No Needs line cites Parts II–IV or VI.
- If neither addition is taken, §12(a) keeps the filed direct route: the symmetric part of "below"
  is a congruence, and the modular law holds on representatives. The Lean proves the instance
  directly (Lab/Wall: Below, Wall, the Lattice, BoundedOrder and IsModularLattice instances).

**C3. Layer 1 against CPN.** Layer 1 restates no network argument.

- §1(a) is CPN §5(a), (e) for n ≥ 1, padded by trivial layers, which CPN §5(e) already allows; the
  case n = 0 is trivial. §1(b) is CPN §5(f)(i)–(ii), padded to 2n and to 4n layers.
- §2(a) is CPN §8(a), as filed ("cited and not proved again"). §2(b) is CPN §7(a)–(b) applied to
  §1(b)'s 4n layers, an upper bound for CPN §8(b)'s lengths (2n − 1)(m + 1)(2m + 1) and
  2(2n − 1)(m + 1)(2m + 1).
- The routes are one-line corollaries of these. The filed description of the Lean's recursion
  (halving on complete pairs, halves in parallel) is a remark on the library, not a route.
- §3 is new beyond CPN §8(c): the relabelling σ into a larger set U, the injection e, the read set
  r, and the letters pure on σ(r). It keeps its filed route through §2(b).
- §4 is the transfer of §§2(b) and 3.
- If CPN renumbers, the design follows CPN's map from filed ids, which CPN's triage asks for.

**C4. Hypotheses that the Lean carries as classes.** Several types must be testable, and §§7, 9, 22
state this as a hypothesis: the hands, the keys, the hands of draws, and the matrices t.Mat (the
library's class arguments Testable t.Mat, Testable (t.Key Ω) and Testable (t.Hand (Draw Ω))). The
README states them as hypotheses, never as instances. Part VI discharges them.

**C5. Citations.**

- *The manuscripts* are cited by printed number and page, never by the `build/main.tex` lines of the
  filing. Printed pages equal page positions; I read the running heads.
  - OAI26TSF (M2): Theorem 13.5, p. 350.
  - OAI26TSF: §13.2.2, with Definition 13.10, from p. 354.
  - OAI26TSF: §13.2.6, from p. 365.
  - OAI26TSF: Definition 13.14, p. 367.
  - OAI26TSF: §13.2.7, from p. 371.
  - OAI26TSF: §13.2.9, from p. 379.
  - OAI26BSD (M1): Definition 4.46 and Lemma 4.47, p. 173.
- *The library* (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line.
  - The namespace is OAI.NumberTheory.RankCircuits.XTR, and OAI.NumberTheory.RankCircuits.Normal
    for Taylor.lean, although the files lie under EllipticRank/XTR.
  - Library names are written in plain type, so that the gate does not take them for pinned names.
  - §24(b)'s declaration combo is private in the library. The README states (b) all the same and
    says so.

**C6. Classification lines are comparisons**, on no Needs line:

- **§7 and RandomMatrices §10.1:** least singular values of square matrices over ℝ and ℂ, as filed.
- **§12(a) and ContinuousRankLatticesAndFiltrationsPartIII §3.3:** §12(a) is the instance Γ = R_G,
  N = the p-tiny elements, val = dim of the addition that Part IV requests. When that addition is
  on main, the design may derive §12(a) from it (C2).
- **§13(a) and ContinuousRankLatticesAndFiltrationsPartII §4.5** (open PR #7002):
  - That section treats opposite pairs x ⊞ x′ = 0 and their cancellation sets
    {z : ⟨z, x⟩ + ⟨z, x′⟩ = 0} in a CAT(0) space with a cone structure. §13(a) is the version up to
    p-tiny errors: "Z splits along (X, X′)".
  - §13(a) is not an instance. Rays are pseudometric with values in R_G, + on flags is not
    associative, and nearness is external.
  - So §13(a) keeps its route, and the design names that section only in the Classification.
- **§24 and Tau Ceti:** `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (A1).

**C7. Titles by mathematics.** Layers and sections take the recommended titles above, or others named
by their mathematics.

- Library words may stay as the names of the objects they denote, never as titles: Lookup, Dither,
  Lab, tilt, codec, reel, spin, glass, cable, wire, twin, tray, projector, deal, damage, push,
  throw, room, keyed, echo, implant, script.
- The filing's "Classification: the collection's own" lines stay as filed.

**C8. One word, one object.** The design names each of the following once and qualifies it in prose.
The library name stays as the declaration name.

- *Inside this part:*
  - **tail**, in three senses: tail(i) ∈ Sub(Goal) (§6); the flag tail and tail2 of §10 (HLC-VI §7);
    and the Gaussian tail(s, x) of §24 (Part I §2).
  - **fold**: fold(A), a map Deck → Goal (§6), against a fold of a : [n] → rays (§16(b)).
  - **curve**: a curve ℝˢ → ℝˢ (§10), against curve(s, x) = P(Z ≥ −x/s) (§24).
  - **Half**: the type bits × Ω (§9), against the predicate Half(a, b, ε) (§22(c)).
  - **copies**: copies(y) (§9), against the copy e_*(g) along an injection (§3, CPN §1(d)).
  - **D**: the leakage D(a, b); the bound D (§5); the second argument of deal(L, D) (§9); the
    scratch set D (§3).
  - Reused letters: L is a word length (§§3–4), a cut (§8(d)), the first argument of deal (§9) and
    a budget (§18). M and B are res m and res b (§5), the bound M of A1, and M(ρ) in §1's route. e is
    an error (§5) and an injection (§3).
- *Inside the family:*
  - **emit**: Part I §9's emit = encode∘decode; Part IV §12's class map; and §19(b) here.
  - **mark**: Part IV §12(b)'s mark(X, t), against mark(i) = −r + i + 1 here (§15).
  - **spin**: Part I §6, against §15's step curve.
  - **key**: Part I §11's Key, against §9's keys y.
  - **send**: Part II §3, against §8 here.
  - **link**: Part IV §14, against §18 here.
  - **deck**: Part III §11 and Part VI's decks of waves, against Deck = V^[2m] here.
  - **energy**: Part II §21 and Part III's E_x(g), against energy X = pair(X, X) here.
  - **seed**: Part II §14's typical seeds, against §13's seed relation.
  - **port**: Part I §5(c)'s port and no port, against Ports(c, a, b) here (§12).
  - **ray**: Part I's ray certificates, against the rays of an ensemble here.
- *Against suppliers:*
  - through(X, i) (§6), against through(a, b) of sectors (HLC-VI §14).
  - line(X, i) (§6), against line(a, r, n) (Part I §10(d)) and line(a, b) (HLC-IV §5).
  - toggle(i, j, A) (§6), against CPN's toggles τ_z and T_(u,f).
  - box: lies in the box r (§14), against box(ω) of a tray (§21) and HLC-IV's boxes.
  - join(y, E, D) (§9), against the joins ⋁ of HLC-III §16.
  - slice (§21), against the slicings of HLC-VI §15.
- *Outside the family:* rays, waves, spin and opposed pairs (SamplingFromExpandingNetsPartII); tilt
  (VerticalFluxReductionPartII); reel (SimultaneousArithmeticRealizationPartII); glass and lens
  (ActivationOfProjectedProductsPartIV); codec (SimultaneousFeasibilityOfPricesPartIII).

**C9. The acceptance test.** `Suggested.lean` imports only the Mathlib and Tau Ceti modules it needs,
and has no sorried data and no `set_option`.

- *Statable from Mathlib alone:*
  - G1 and G2;
  - §3's theorem, stated with Equiv.Perm on I → Bool, Function.Embedding and Finset, with "g
    descends to s" written out as a hypothesis;
  - §12(c) and §20(c), in any lattice or bounded modular lattice (`IsModularLattice`, `IsCompl`);
  - §24(a)–(c), with `ProbabilityTheory.gaussianReal`. The design states these with Part I's real
    owe and tail when Part I's `Suggested` module is on main. Otherwise it uses the integrals
    directly.
- *Statable once CPN's `Suggested` module is on main:* §1 and §2(b). Until then they are recorded
  as not statable at the pins, and they are not given local copies of CPN's definitions.
- *Not statable at the pins:* §§4–23 in their filed form. They need HLC's internal types, scales,
  R_G and length categories, and are recorded as such, as the sibling parts do.

## Final targets

Every filed section is a final target at the filed generality, with the filed status: T1, or
"definitions" for §10. Notation is as filed. The library locators are files and declarations of
OAI26lib at commit 25d68c0, under `lean/OAI/NumberTheory/EllipticRank/XTR` (C5). Triage read the
declarations named below in the files (report, "Checks"). For the other files the design checks the
declaration names that the filed Source lines point to.

**(K)** marks the results that Part VI applies directly.

1. **§1(a)–(b)** (T1, C3).
   - Statement: every family A → Sym(X) with |X| ≤ 2^n factors in 2n additive layers; in 2n layers
     with values keeping k; and in 4n layers with values respecting k.
   - Library: Lookup/Factors (Factors, pad, Keeps, Respects), Lookup/Bisect (factors), and
     Lookup/Partition (factors_keeps, factors_respects).
2. **§2(a)–(b)** (T1, C3).
   - Statement: (id_S × π_a)_a compiles in length 4n(m + 1)(2m + 1), with every controlled value
     respecting (resp. keeping) k.
   - Library: Lookup/{Sequence, Line, Compile}, with lookup.
3. **§3, the short menu** (T1). This is the theorem as filed, for finite I and U, a finite menu ℱ
   with |ℱ|·2^|I| ≤ 2^m and m(m + 1) + |I| ≤ |U|, and L = 4|I|(m + 1)(2m + 1). Library:
   Lookup/Local, small_menu.
4. **(K) §4, internal menus** (T1).
   - Statement: Scripts(ℱ, Γ, m) holds for some menu Γ on U whenever |ℱ|ₕ·2^(|I|ₕ) ≤ 2^m and
     m(m + 1) + |I|ₕ ≤ |U|ₕ; §2(b) holds for internal data; and the echo laws.
   - Library: Lookup/H (hword, hlookup), Lookup/Rep (echo, Patch, implant, Scripts, scripts).
5. **(K) §5, the profile lemma** (T1).
   - Statement: for a tilt b and a legal r : ℕˢ × ℕˢ → R_G with the four filed hypotheses,
     M(D − 2e) − 4BD ≤ r(m, 2m).
   - Library: Dither/Cone (Tilt, m, B, M, MB, cone).
6. **§6(a)–(c), corners** (T1). Library: Dither/Corner (through, line, col, toggle, fold, fan,
   corner).
7. **§7(a)–(c), the rank of a random 0/1 map** (T1).
   - Statement: for T semistable at ε, avg_A avg_x dim fold(A)(Π_k T(x_k)) ≥
     M(dim V − 4ε) − 4B·dim V, and avg_A avg_x cost(fold(A), Π_k T(x_k)) ≤ 8B·dim V + 10M·ε,
     with t.Mat testable (C4).
   - Library: Dither/Rank (ravg_fresh, Stable, probe, shift, Stable.rank, cost, Stable.cost_bound).
8. **§8(a)–(d), leakage through a map into a sector** (T1). Library: Dither/Send (send, cost_bounds,
   leak_send, leak_image, leak_send_lower).
9. **(K) §9(a)–(c), codecs** (T1).
   - Statement: if both deals are semistable at ε, there is a codec for
     (tilt, S, 4(8B·dim V + 10M·ε)).
   - Library: Dither/Fix (deal, stable_deal, damage, copies, freeze) and Dither/Codec (Codec, pad,
     encode, codec).
10. **(K) §10, ensembles, cuts and rays** (definitions). Library: Lab/Base (Lab, mass, mean, Stat),
    Lab/Ray, Lab/Bend (flip), Lab/Metric (Near, Mild).
11. **(K) §11(a)–(g), metric laws and nearness** (T1). The chain lemma (f) needs no mildness.
    - Library: Lab/Metric (cs_of_quad, which is Mathlib's `discrim_le_zero`; pair_super, d2_formula,
      triangle, add_d2, tr_diff, the Near and Mild laws, scale_pair).
    - Also Lab/Chord, Lab/Tail, Lab/Bay (add_length) and Lookup/Activate (Ray.chain).
12. **(K) §12(a)–(c), the wall** (T1, C2).
    - Statement: Wall(E, p) is a bounded modular lattice, with the dim criteria of (a), and the
      complement and ports criteria of (b). The lattice facts of (c) hold in any lattice and in
      bounded modular lattices.
    - Library: Lab/Wall (Below, Wall, wall, wall_le, wall_dim_le, wall_eq_iff, wall_eq_bot,
      wall_eq_top), Lab/Bits, Lab/Parse, Lab/Projector (gap).
13. **(K) §13(a)–(b), opposed pairs and calibrated systems** (T1). Library: Lab/Bay, Lab/Slice
    (Beam.d2).
14. **(K) §14(a)–(c), rescoring and whole rays** (T1). Library: Lab/Bend, Lab/Integer, Lab/Horn.
15. **§15(a)–(c), unit steps and literal bits** (T1). Library: Lab/Reel, Lab/Bits.
16. **(K) §16(a)–(d), scores, folds, Horn implications and waves** (T1). Library: Lab/Fold, Lab/Horn.
17. **(K) §17, pullbacks** (T1). Library: Lab/Room, Lab/Projector (wall_pull).
18. **(K) §18(a)–(b), cables, wires and twins** (T1). Library: Lab/Cable.
19. **(K) §19(a)–(b), parses and glasses** (T1). Library: Lab/Parse, Lab/Glass.
20. **(K) §20(a)–(d), costs along a cable and ladders** (T1).
    - (c) is a lattice identity in bounded modular lattices with the bad of Part I §7(d).
    - Library: Lab/Cost, Lab/Green, Lab/Lift.
21. **(K) §21(a)–(b), trays and slices** (T1). Library: Lab/Tray, Lab/Slice.
22. **(K) §22(a)–(c), projectors** (T1).
    - Statement: a packed tray with B⁻¹ ≺_p share has a projector. Slices are packed.
    - Library: Lab/Projector, Lab/Project.
23. **(K) §23(a)–(b), keyed families and activation** (T1). Library: Lookup/Activate (Keyed,
    Ray.word, block, echo_key).
24. **(K) §24(a)–(c), one-step Gaussian expansions** (T1). Let Z be standard Gaussian, φ_s(x) = E max(sZ + x, 0)²
    and curve(s, x) = P(Z ≥ −x/s).
    - (a) For s > 0: |φ_s(x + y) − φ_s(x) − 2y·owe(s, x) − curve(s, x)·y²| ≤ min(1, 2|y|/s)·y².
    - (b) If t² + s² = u², then φ_u(x) = E φ_s(x + tZ).
    - (c) If moreover s > 0: |φ_u(x) − φ_s(x) − curve(s, x)·t²| ≤ c₃(|t|/s)·t², with c₃ = 2E|Z|³.
    - Library: Taylor (curve, taylor, combo, taylorC, heat).
    - Mathlib: `ProbabilityTheory.gaussianReal_conv_gaussianReal` and
      `ProbabilityTheory.gaussianReal_map_const_mul`.
    - Tau Ceti: `TauCeti.Probability.integral_abs_pow_three_gaussianReal`, which gives
      c₃ = 4√(2/π).

**General statements beside the filed ones (item 3 of the brief).** Both are standard-level forms
with the filed routes, statable at the pins (C9). The filed §§5 and 7 are not instances of them: they
live over R_G with hyperfinite index types and residue sums. They stay final targets as filed.

- **G1, the profile lemma over a linearly ordered field.**
  - Let K be a linearly ordered field, b ≥ 1 a natural number and m = b + b². Let r : ℕ × ℕ → K and
    D, e ∈ K with e ≥ 0.
  - Assume r ≥ 0, and r(m, j) ≤ r(m, 2m) for all j.
  - Assume 0 ≤ r(i + 1, j) − r(i, j) ≤ D for all i < m and all j.
  - Assume, for i < m and j < 2m, that
    D/2 − e + (r(i + 1, j) − r(i, j))/2 ≤ (r(i + 1, j + 1) − r(i, j + 1)) + (r(i + 1, j + 1) − r(i + 1, j)).
  - Then (b + b²)(D − 2e) − 4bD ≤ r(m, 2m).

  Route: filed §5 with finite sums. I checked it line by line (report). The column indices stay
  ≤ 2b² + b < 2m. The bound w(b) − w(0) ≤ 5D/2 ≤ 3D uses D ≥ 0, which follows from the increment
  hypothesis.
- **G2, the expected rank of a random 0/1 map on a semistable family of subspaces.**
  - *Data.* Let k be a field, V a finite-dimensional k-vector space and Ω a finite nonempty type.
    Let ε ∈ ℝ and T : Ω → Submodule k V.
  - *Semistability.* With uniform averages over Ω, assume avg dim T ≥ dim V/2 − ε, and
    avg dim(T ⊓ Z) ≤ dim Z/2 + ε for every subspace Z.
  - *The random map.* Let b ≥ 1 and m = b + b². For A : Fin (2m) → Fin m → {0, 1}, let
    fold(A) : V^(2m) → V^m send (v_k) to (Σ_{k : A(k, i) = 1} v_k)_i.
  - *Conclusion.* Averaging uniformly over A and over x : Fin (2m) → Ω:
    - (b) E dim fold(A)(Π_k T(x_k)) ≥ (b + b²)(dim V − 4ε) − 4b·dim V;
    - (c) E cost(fold(A), Π_k T(x_k)) ≤ 8b·dim V + 10(b + b²)ε, where
      cost(f, U) = (dim U − dim f(U)) + (dim W − dim f(U)).

  Route: filed §§6–7 with G1. It needs:
  - the leakage identity D(f(a), b) = D(a, f⁻¹b) for linear maps, which follows from
    dim f(a) = dim a − dim(a ⊓ ker f) and f(a) ⊓ b = f(a ⊓ f⁻¹b);
  - the modular law and `Submodule.finrank_sup_add_finrank_inf_eq`;
  - resampling one coordinate of a uniform hand.

  The design may take a division ring, or modules of finite length. When every T(ω) is 0 or V, this
  is the statement on the image of a product of copies of V that the filed Classification of §7
  describes. No roadmap or library states it (report: searches for random 0/1, Bernoulli or binary
  matrices, expected rank, semistable subspace families, Brascamp–Lieb and operator scaling).

## Suppliers

**On the board (designs, or targets with designs).** None is in `merge-order/ORDER.txt` yet, and
this part follows all of them. I checked every cited section head and clause letter in their filed
texts. They are cited by filed id until their READMEs exist.

- **ExtractionOfGaussianFlags** (Part I; target #42163, design #43145; the base).
  - §2: owe(σ, a), tail(σ, a), with its addition A1 at StandardDistributions §1.10.
  - §7(d): literals, apart, bad, flag transfer.
  - §7(g)(i)–(ii): residue integrals at two scales.

  Part I's triage lists this part as a consumer with these ids (its C1). It also lists §§8, 9(e)
  and 14(e), which this part names in its Scope prose only.
- **ControlledPermutationNetworks** (design #42691): §§1(d)–(e), 2(c), 4, 4(a), 4(c), 5(a), 5(e),
  5(f)(i)–(ii), 7, 7(a)–(b), 8(a), 8(c), all present in its filed text. Its triage lists this part
  as a consumer with these ids and places CPN before this part in the merge order.
- **HyperfiniteLengthCategories** (HLC, design #42849): §5, transfer; §§6–8, internal maps, [n],
  |A|ₕ and testable types (internal types themselves are §4, which the design adds); §§9–11,
  legality.
- **HyperfiniteLengthCategoriesPartII** (#42868):
  - §1, the relations; §2, scales; §6, R_G, val, res, √; §7, small types; §8(e), attained extrema
    (used in §9(b)'s route);
  - §11(b), (d), residue integrals; §12(b), (d), residue sums, averages and invariance under
    bijections; §13, telescoping;
  - §14(f), internal permutations.
- **HyperfiniteLengthCategoriesPartIII** (#42875): §4, length categories; §§7–9, modularity,
  leakage and subobjects; §12, maps, images, kernels and D(f(x), y) = D(x, f⁻¹y); §14, subobjects
  as objects; §§15–17, products, single_i, copi and joins, with §17(e).
- **HyperfiniteLengthCategoriesPartIV** (#42876): §§2–4, flags, cuts, boxes, const, 1_u, +, shift,
  scale and rescore, with §4(c)–(d); §7, tr and over; §9, the joint frame; §§10–11, pair.
- **HyperfiniteLengthCategoriesPartVI** (#42895): §7 with §7(c), owe and tail of flags; §10, d of
  flags through fine points; §12(a), (b), (d), integral flags, step families and ZSeg; §13(a),
  pseudometric laws and the four-point estimate; §13(e), packets, tapes, menus, sew, align,
  preserves, pure and himage; §14(a), sectors, obj, up, down and see.
  - Its triage's consumer list omits this part and Part VI. The design of
    HyperfiniteLengthCategoriesPartVI should add them, with these ids (report).
  - HLC Part I's triage lists this part with §§5, 8, 12 only. This part uses §§4–11.

**On an open pull request, in the merge order.**

- **ContinuousRankLatticesAndFiltrationsPartIII** (open PR #7443; `merge-order/ORDER.txt` line 7).
  §§2.1 and 3.1–3.3 are cited. §3.3 is the real-valued quotient, and §3.2 is modularity. Two
  additions are pending, requested by other parts (C2). This part cites them and files neither.
  - The Γ-reading of (V1), (V2) and §§2.1, 3.2 in its Conventions: HyperfiniteLengthCategoriesPartIII,
    C4 of its triage.
  - A section after §3.3, "The quotient of an isotone valuation with values in an ordered abelian
    group", for a convex subgroup N. It is requested by ExtractionOfGaussianFlagsPartIV §12, whose
    filed text gives the statement and route. I checked the route: it uses §2.1(b), (c), (d), (h)
    and §3.2 there.

**On main.**

- **StandardDistributions §1.10** (real Gaussian), with Part I's addition A1 (hinge moments).
- **RandomMatrices §0.1** (product extensions; Tau Ceti `ProbabilityTheory.HasLaw.prod_extension`)
  and **§2.5**, with addition A1 below.

**Addition (searched as the report records).**

- **A1, to RandomMatrices §2.5: a finite replacement inequality for martingale differences.**
  - *Statement.* Let (Ω, P) be a probability space, F_0 ⊆ ⋯ ⊆ F_n σ-algebras and, for
    1 ≤ j ≤ n, ξ_j square-integrable and F_j-measurable. Assume E[ξ_j | F_(j−1)] = 0 and
    E[ξ_j² | F_(j−1)] = σ_j² almost surely, with constants σ_j ≥ 0.
  - Put S = Σ_j ξ_j and s² = Σ_j σ_j², and let Z be standard Gaussian.
  - Let φ : ℝ → ℝ be twice differentiable, with |φ″| ≤ M and φ″ K-Lipschitz. Then
    |Eφ(S) − Eφ(sZ)| ≤ Σ_j E min(Mξ_j², K|ξ_j|³/6) + Σ_j E min(Mσ_j²Z², Kσ_j³|Z|³/6),
    and hence ≤ (K/6)Σ_j(E|ξ_j|³ + σ_j³E|Z|³).
  - *Route (checked; report).* This is the filed one.
    - Adjoin independent Gaussians Z_j (§0.1 there). Put τ_j² = Σ_(i>j) σ_i² and
      h_j(x) = Eφ(x + τ_jZ), so that h_(j−1)(x) = E h_j(x + σ_jZ_j)
      (`ProbabilityTheory.gaussianReal_conv_gaussianReal`).
    - Telescope over j. Expand by Taylor at S_(j−1), with remainder min(My², K|y|³/6).
    - The linear terms vanish: the conditional mean is 0, and Z_j is centred and independent. The
      quadratic terms agree, because σ_j² is a constant.
  - *What exists.* RandomMatrices §2.5 asks for the finite-dimensional replacement for independent
    coordinates (T §2.2.4 there). Tau Ceti proves it for C^(r+1) tests:
    `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le`. That statement differs from A1 in
    three ways: it needs independence, it assumes a bounded third derivative where A1 assumes a
    Lipschitz second derivative, and it has no min form. So the whole statement is the addition.
    - MartingaleCentralLimitTheorem (main) proves its CLTs by McLeish's product method and states
      no replacement inequality.
    - SteinsMethodForNormalApproximation (main) leaves replacement to RandomMatrices §2.5.
    - RandomPerceptrons §7.3 (main) is independent.
  - *Placement and use.*
    - The host is RandomMatrices §2.5, as filed. MartingaleCentralLimitTheorem §1.1's martingale
      difference arrays are the same hypotheses with one row. The addition may state them in that
      vocabulary: neither MartingaleCentralLimitTheorem nor its supplier MarkovChainsAndRenewal
      cites RandomMatrices, so this creates no cycle.
    - A1 is on no route here or in Part VI: §24 and Part VI §13 name it in their Classification
      only. It blocks nothing.

**Mathlib and Tau Ceti names the routes cite**, each checked at the pin:

- Mathlib: `discrim_le_zero` (§11(b)), `sup_inf_assoc_of_le` (§§12(c), 20(c)),
  `Submodule.finrank_sup_add_finrank_inf_eq` and `Submodule.finrank_map_le` (G2),
  `ProbabilityTheory.gaussianReal_conv_gaussianReal` and
  `ProbabilityTheory.gaussianReal_map_const_mul` (§24(b), A1),
  `ProbabilityTheory.variance_id_gaussianReal` and `ProbabilityTheory.integral_id_gaussianReal`
  (§24(c)).
- Tau Ceti: `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (§24(c)),
  `ProbabilityTheory.HasLaw.prod_extension` (A1).

**Merge order.** After Part I, CPN, HLC I–IV and VI, and ContinuousRankLatticesAndFiltrationsPartIII,
and so after their own suppliers. Before ExtractionOfGaussianFlagsPartVI. It needs no place relative
to Parts II–IV.

## Consumers

- **ExtractionOfGaussianFlagsPartVI** (#42168), by the filed ids of C1.
  - Its §3, the compiled menu, uses §4.
  - Its §§4–5, grading and dithered rounding, use §§5, 9 and 22.
  - Its decks of waves, slices, projectors and the vertical carry (§§6–12) use §§10–23.
  - Its replacement step and Gaussian law (§§13–14) use §24.

  It cites A1 only as a classification.
- **Through Part VI:** the extraction theorem (Part I §8, proved in Part VI §17) and its users:
  - VerticalFluxReduction I–III (#42191–#42193);
  - the end goals the filing names, TateShafarevichFiniteness (main), RankAndOrderOfVanishing and
    ZerosOfEllipticLFunctions.

  No other filed target cites this part (report: the RestrictionToSynchronizedIntervals and
  InternalWeakCurves issue texts, and every filed and triage file on the board).
- **Through A1, G1 and G2:**
  - quantitative normal approximation for martingales (RandomMatrices, MartingaleCentralLimitTheorem
    and SteinsMethodForNormalApproximation readers);
  - random linear algebra over arbitrary fields.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | Theorem 13.5 (p. 350); §13.2.2 with Definition 13.10 (from p. 354); §13.2.6 (from p. 365); Definition 13.14 (p. 367); §13.2.7 (from p. 371); §13.2.9 (from p. 379) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition (M1) | Definition 4.46 and Lemma 4.47 (p. 173) | same repository and commit; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the files and declarations of Final targets (C5) | same repository and commit; keyed by `EllipticRank/XTR/Dither/Rank.lean`; `author-page`, certified |

- The keys are those of the family's other packages; `packages/ExtractionOfGaussianFlagsPartV/sources.toml`
  records the three.
- Both manuscripts are machine-written and not refereed. They are comparisons only (§25), and I
  checked each filed difference against them (report).
- The library is consulted as text; nothing was built.
- A1 is a standard Taylor-and-telescoping argument and needs no further source. The design may add
  a textbook attribution for the Lindeberg method, Tao's *Topics in random matrix theory* §2.2.4,
  which RandomMatrices already cites.
- No text is missing, so `needs-references.toml` is not written.

## Risks

- **R1. Foundations far above the library.** Every object of Layers 2–3, and §4 and §23, rests on
  open board designs that are not yet written: HLC I–IV and VI, Part I, and CPN for Layer 1.
  ContinuousRankLatticesAndFiltrationsPartIII is an open PR whose two needed additions are pending.
  - This part can be designed against their filed ids, but it merges only after them.
  - If HLC renumbers, the design follows HLC's table from filed ids to sections.
  - If Part I's §7(d) changes (bad, flag transfer), §20(c)–(d) must follow.
- **R2. The acceptance test is thin in the filed form.** Only §§3, 12(c), 20(c) and 24 are statable
  as filed at the pins. G1 and G2 carry the substance of Layer 2 (C9). The rest waits for the
  `Suggested` modules of HLC, Part I and CPN. `Suggested.lean` must not fill the gap with sorried
  data or with copies of supplier definitions.
- **R3. Additions.**
  - If RandomMatrices does not take A1, nothing breaks: A1 is classification only. §24 keeps its
    direct route.
  - If CRLF-III does not take the two additions, §12(a) keeps the direct route (C2).
- **R4. Unrefereed sources.** The manuscripts and the library are machine-written. Triage checked
  by hand, without error found:
  - the routes of §5, §6(a), §7(a)–(c), §9(b)–(c) (the averaging and invert steps), §12(b)–(c),
    §15(a), §20(a), §20(c), §24(a)–(c) and A1;
  - the statements of fourteen library files against the filed text (report, "Checks").

  The other Lab files (21 of 24) and Lookup/{Bisect, Partition, Sequence, Line, Compile, H} were
  not read here; CPN's triage read the Lookup files. The design rechecks the declarations it names.
- **R5. Size and homonyms.** 24 sections, fourteen of them in Layer 3. The filing reuses many
  names inside the part, the family and the suppliers (C8). A design that keeps the library's names
  without qualification will be ambiguous: tail has three meanings inside this part alone.
- **R6. External predicates along moderate ranges.** §§11(e)–(f), 16(a)–(b) and 23(a) carry p-tiny
  errors along p-moderately many steps. They do so through residue sums (HLC-II §13) or the c(i)
  device of §11(f), never by an internal induction on an external predicate. A design that shortens
  these routes must keep that.
- **R7. Testability hypotheses** (C4) are class arguments in the Lean and hypotheses here. Part VI
  must discharge them, through Part I §11(b) or the size facts of HLC-II §14. A design that turns
  them into instances would need those facts here, against C2.
