# Triage report: TARGET-FrobeniusShearsOnGridsPartVI (board issue #47367)

Verdict: **part-ii**. Name FrobeniusShearsOnGridsPartVI, Base FrobeniusShearsOnGrids. The brief is
`packages/FrobeniusShearsOnGridsPartVI/target.md`. This report records what I searched, what I found and
why. Line numbers of sources are lines of the worker's extractions (`OAI26lib …` and `OAI26BSD line N`),
for checking only.

## 1. What I read

- The whole filed text (`filed.md`, §§1–11, the Notation, the "Owned elsewhere" paragraph, the
  one-name paragraph, "Why it matters", Known sources, Licence).
- The triage briefs of the other parts:
  - Part I, Part II and Part III (board main);
  - Part IV, written by another worker and not yet on board main. I read it read-only from the fork
    branch `chris-x63/TARGET-FrobeniusShearsOnGridsPartIV`: its `target.md`, `filed.md` and
    `sources.toml`.
  - Part V has no triage. I read its issue body (#47241) read-only.
- The supplier briefs and READMEs named in the Suppliers table of the brief, at the ids I translated.

## 2. Consolidation (step 0)

- **Board targets and designs.** I compared the filing, by object, with every open target and design in
  the brief's list.
  - The DESIGN and TARGET jobs with board files: I searched their `filed.md`, `target.md` and `README.md`
    for the ten file names and for the notions. Only #47367 names Freeze/LoomPlot, Shuttle, FrostCost,
    Freight, Boarding or PassageFare. The other filings that name a Winder, Dock, Cargo or Clearance
    file mean other folders: GS/Winder; PR/, Protocols/, Reef/ and SD/Dock; IPC/Cargo and HostCargo;
    AM/Offers/ and J/Clearance.
  - "freight", "frost fee", "row readout", "insertion matrix", "course of z" and "family of permutation
    matrices" occur in no other filed text. "clearance" occurs in four others, in other senses (a
    decoding automaton; RC/Lens and J/ files).
  - The twenty open TARGET jobs with no board file: I fetched their issue bodies read-only (#47705,
    #47658, #47628, #47626, #47618, #47576, #47528, #47513, #47506, #47492, #47443, #47431, #47430,
    #47419, #47379, #47188, #47030, #47029, #47031, #47025). None restates these files or notions. Three
    cite FrobeniusShearsOnGrids Part I (#47025, #47431, #47658). None cites Part VI.
  - Part IV (#47125) and Part V (#47241): Part IV's brief assigns "row readouts, windings, dials, freights
    and pole bounds" to this part. Part V restates Port, Harbor, Retreat, Column and Flash (poles,
    families of poles, the port), which this part only cites.
- **Conclusion.** No two designs would plan the same theory, so there is no merge.

## 3. Ownership (step 1)

- `roadmaps grep -i` on main and every open head, for each of:
  - `freight`;
  - `frost fee|frostFee|frost of a swatch`;
  - `row readout|readout of p at`;
  - `insertion matrix`;
  - `LoomPlot|PassageFare|FrostCost|Freeze/Boarding|Freeze/Winder|Freeze/Shuttle`;
  - `family of permutation matrices|PMBranch`;
  - `has clearance|Clearance \(`;
  - `FrobeniusShearsOnGrids`.

  Every one returned no match.
- Pinned Mathlib and Tau Ceti:
  - nothing internal, no budgets, slot bundles, reels, freights or clearances;
  - no lemma relating `Equiv.Perm.permMatrix` of a product permutation to `Matrix.kronecker`. I
    searched `permMatrix` next to `kron|prodCongr|sumCongr` in Mathlib, and `permMatrix|kronecker` in
    Tau Ceti; the Tau Ceti hits are chain-complex Kronecker maps and a quantum-group pairing.
- So no duplicate. The part continues the six-part family FrobeniusShearsOnGrids, whose earlier briefs
  ask that later parts be `part-ii` with Base Part I.

## 4. Supplier ids and the check of every cited clause

Two read-only helpers located the cited text in each supplier. I read every flagged line myself, and
the lines behind every correction in C3. The id scheme of each supplier comes from its own brief:
- minor id = filed §, layer splits as stated: HyperfiniteLengthCategories and its Parts II and III
  (design READMEs), InternalWeakCurves C1, IndexBoundsOnSubquotientsPartII C1, SlotBundlesOfStations C1,
  SimultaneousVerticalRestriction C1, SimultaneousTranslatedFlagsPartII–V C1,
  EllipticCurveEnvironmentsPartVI and VII C1;
- SpecializationToCommonQuotientsPartII C2: §N(x) = N.m;
- Part IV B1: item (k.m) = section k.m;
- the open-PR READMEs of EllipticCurveEnvironments, RestrictionSpacesOfStations and its Parts II–III,
  RestrictionToSynchronizedIntervals and LocalDifferentsThroughEmbeddings. I checked §3.8 at PR #9539's
  head with `roadmaps show`; it agrees with the board copy except for a heading wording in (f).

**Found as cited** (content and use agree). Examples of the substantive ones:
- InternalWeakCurves 4.21 has the inverse rule with cost c + vol_b − vol_a (used by 6.2).
- SlotBundlesOfStations 4.22(d) is the branch budget 6·tax(s) under Route (5.7), and 4.15(c) is the
  width budget max(0, x − y)·ν_s (6.5).
- SpecializationToCommonQuotientsPartII 2.7(ii) is compatibility along br given PlaceAPI, and 2.8(i)
  is the copy of a raw budget to the corrected bundle (5.8).
- RestrictionSpacesOfStationsPartII §3.10(7), (8), (10), §3.11(21), (22), §3.16(b) and §3.9(5) are the
  flight, hot and cold pages and the factory clause (5.4)–(5.8), (8.5).
- SimultaneousTranslatedFlagsPartIV 1.3(a), (e), (f), 2.5(a), (b), (e) and 2.6(c) are safety, the
  cleared family's OkB and height, units at test primes and the map of gl_T (7.3), (8.6).
- SimultaneousTranslatedFlagsPartIII 3.7(f) is the stamp of mark(c, j·λ_l) (9.10). Its 2.4(b)–(d)
  give enc, the targets, η, κ and b_l(hor) = anchorFreq·shearBase²·b_l(ver) (10.5)–(10.8).
- IndexBoundsOnSubquotientsPartII 4.13(b) says pm is integral, of row height 0, Full and
  multiplicative (8.7), (8.8).
- SimultaneousVerticalRestriction 1.5 gives awaken and the lift, 1.3(b) clones, 1.6(a) the low
  palette with δ^10 = wick, 2.8(b)(iii) and (d)(iii), and 2.10(a), (c) (§§2, 8, 10).
- EllipticCurveEnvironmentsPartVII 4.4(c)–(e) are the matrix, change of group and board (§1).
- LocalDifferentsThroughEmbeddings §3.8(b) is the class; §3.8(g) is "the class holds" (`placeAPI`).
- HyperfiniteLengthCategoriesPartII 5.14(b) gives 1 ≺_(Q_i) Q_j for i < j, which by 1.1(a) means
  Q_i^m < Q_j for standard m.
- Part IV 1.10, 3.1, 3.2, 4.3–4.5, 6.6, 6.7, 7.7, 7.8, 8.1, 8.2, 8.5 and 8.9 are in its filed text, as
  cited.

**Corrections** (brief C3; each read at the supplier):
1. STF II: pitch is defined in filed §8 (2.8), not §7. Tone(E) is in §7 (2.7), not §10.
2. STF III: I_E is defined in §1 (1.1).
3. ECE VI §3 defines strain, the bow and gates only. d, G_d and K are job data of EllipticCurveEnvironments
   §4.13(c).
4. LDE I: the Remark of §3.8 only sources the nine statements. That the class holds is §3.8(g). The
   filed Lean position Place/Complete:84 is `theorem placeAPI : PlaceAPI` (OAI26lib Place/Complete
   extraction line 88).
5. RSS III §1.2(c) assumes the inertia criterion; §1.2(c′) gives coherence when Ram(p) fails, with no
   hypothesis. The class enters (5.8) only through SpecializationToCommonQuotientsPartII 2.7(ii).
6. Flight page (8) concludes Flies for atPrime(p, A). FliesB is that by definition (RSS II §2.7(b)).
7. STF IV 1.2(b) states B_T(unif w) = vert(V_T w) without the factor β_E. The route of (7.4) needs
   "vert commutes with a scalar factor", which holds because products of families are componentwise
   (RSS II §1.2(a)).
8. η_T = η_l(ver) is in STF IV's 1.2 Definitions, not 1.4(a).
9. κ_l(c) = 1/(b_l(ver)·shearBase²·c²) is derived from STF III 2.4(d): its definition and the
   statement s_l² = W₀/(b_l(ver)·shearBase²).
10. "u < d < G (STF IV)": STF IV 1.1 states u < d_z only. u < G is the order of the camp's scales
    (RSI II 3.9(a), u = QS_200000000, G = SlackS_600000000), by HLC II 5.14(b)–(d).
11. X(s) is RSS II §1.4(b). mat(I, J) is RestrictionSpacesOfStations §1.5(a): IndexBoundsOnSubquotientsPartII
    4.13 says so, and SimultaneousVerticalRestriction 1.1 and 1.3 only use it.
12. Differents are RSS III §1.2(d). §1.4(b) is the scalar factor in br.
13. "x ≺ y gives |x| < |y|" is HLC II 1.1(b).
14. HLC II §7 (2.7, legal residue families) is on §5's Needs line, but no route step uses it.

None of these makes a filed statement false: in each, the content exists one clause or section away,
or follows in one line.

**Notes for the supplier briefs, not acted on.** SimultaneousTranslatedFlagsPartV's brief says this
part cites it "without an id"; the filing cites its §5 (1.5). IndexBoundsOnSubquotientsPartII's
consumer list lacks this part. SimultaneousTranslatedFlagsPartIV's consumer line omits §5(b).

## 5. Routes and the class of place data

- I read the Lean of the four headlines and compared its hypotheses with the filed ones:
  - Freight.br (OAI26lib Freight, extraction line 81) takes `[PlaceAPI]`, `s.Mod z.u`, `z.OkB A`,
    `0 ≤ r`, `z.u.Mod r` and `htB A ≤ₐ r`;
  - Signal.freight (Cargo line 44) takes `[PlaceAPI]` and `r ≤ Q 100000000`;
  - Admits (Boarding line 92) is `c ∣ masterN ∧ cost c ≤ Q 100000000`;
  - Admits.freight (Boarding line 113) takes `[PlaceAPI]`;
  - dock_split (Dock line 88) has no side condition.

  All match the filing.
- PassageFare has `variable [PlaceAPI]` at line 90, so ash_small, frost_low and frost_high take the
  class, as filed. Their filed routes do not use it:
  - RSS III §1.2(d) and SBS I 1.1(d), 1.3 take no class; SlotBundlesOfStations' filed text never
    mentions PlaceAPI;
  - the facts that rd is moderate at QS_200 and that ramified primes lie in ★𝔅 are fields of the
    staff (RSI II 3.8(b)), which every filing carries (3.10(a));
  - #𝔅 ≤ C and p ≤ C for p ∈ 𝔅 are part of a base (EllipticCurveEnvironments §4.12, whose clauses
    (c)–(e) take PlaceAPI but are not used).
- **G2 (unconditional).** Since LDE I §3.8(g) proves the class, every "given the class" statement holds
  without it.
- **G1 (bare setups).** SpecializationToCommonQuotientsPartII's own brief (its G1) states every theorem
  of its Layers 1–2 for bare setups, without P(1/2), and asks that the library not carry P(1/2) where
  it is unused. This part uses only its 1.1, 1.3, 1.4, 2.6, 2.7(ii) and 2.8(i), (ii), (v), (vii), all
  in Layers 1–2. Under the filed freight, clause (ii) ranges over setups, which contain P(1/2). If
  P(1/2) failed there would be no setup, and clause (ii) would be empty. So the bare freight is
  strictly more informative, and G1 states it beside the filed one.
- **The arithmetic of §10**, re-derived:
  - (10.6): cost < 2·rank·ℓ̂²·Q_2000000·Q_3000 ≤ Q_2000000³ < Q_100000000.
  - (10.7): b ≤ b·c_l(hor)² = η_C ≤ θ, because anchorFreq/x ≥ 1 for x ≤ wick⁸. And θ ≤ Q_20000000² <
    master(E) ≤ b·master(E)², because b·master(E) ≥ 1.
  - (10.8): κ_l(c) < ℓ̂²·x/η_C from the right inequality of (10.7). So cost < 2·rank·ℓ̂⁴·Q_3000·x ≤
    Q_10000000³·wick⁸ = wick⁵.
  - (10.9): vt ≤ 2·rank·4^m·ℓ̂²·Q_2000·wick⁸ ≤ wick⁵.
  - (10.11): fee(s) ≤ t·ν_s·(n₀/ℓ_s + Q_200^(m′)), with n₀ = 24·2^m. This uses self_s ≤ 2t²/a_s ≤
    4t·ν_s/ℓ_s, from ν_s ≥ t·ℓ_s/b_s and b_s ≤ 2a_s (RSS I §1.6(a), (b)). With t ≤ 2·wick², 1/ℓ_s ≤ 2/δ
    and δ^10 = wick, the bracket is at most 1/Q_2000000, since (8n₀·Q_2000000)² ≤ Q_10000000 and
    4·Q_200^(m′)·Q_2000000 ≤ Q_10000000.
  - (10.12): √wick·(n₀·Q_3000000 + Q_200^(m′)) ≤ 1.

  Each step is correct.
- §§1–4: the Kronecker orders agree. mat(wind_I A) = mat A ⊗ 1_I has the lane first; bd of a constant
  family is 1_I ⊗ mat with the block index first, as STF IV 1.2 says ("the block index in Spect
  first"); sky = 1_Spect ⊗ ((A ⊗ 1_EPR) ⊗ 1_Pack). The split (4.8) is (4.6) times (4.7) with
  play(w)·play(w′) = play(w·w′) (STF II 2.10(b)).

## 6. Locators

- I fetched the ten restated files through the sources service at commit 25d68c0 (author-page,
  certified). A `.lean` extraction has four header lines, so filed `File:N` is extraction line N + 4.
- A script compared each filed `name :N` with extraction line N + 4. All 145 positions land on the
  named declaration; there is no miss. Examples: LoomPlot :21 is play_render (line 25); Dock :84 is
  dock_split (88); Freight :77 is br (81); Cargo :40 is Signal.freight (44); Clearance :117 is
  PMBranch.freight (121); Boarding :109 is Admits.freight (113); PassageFare :89 is ash_small (93).
- No sorry, admit, axiom or native_decide in any of the ten files, nor in Place/Complete,
  Archive/Frequency, Archive/Palette, Archive/Lift, Freeze/Price, Freeze/Torch or Freeze/Wind. None
  of the ten has a copyright line.
- Freeze/Loom (support, restated by Part IV) returned "network trouble" once. Nothing here depends on it.
- Archive/Frequency defines hiSlot as the slot at anchorFreq, (Q 3000000)⁻¹ and √wick (line 44), as
  RSI II 3.9(b) says. Archive/Palette defines LowFreq as Q_20000000⁻¹ ≤ a ≤ wick⁸ (line 27), as
  SimultaneousVerticalRestriction 1.6 says.
- Mathlib names, at the filed lines of the pinned Mathlib:
  - Matrix.kronecker (Kronecker.lean:273);
  - Matrix.mul_assoc (Data/Matrix/Mul.lean:505);
  - Subring.matrix (Data/Matrix/Basic.lean:808);
  - Valuation.integer (RingTheory/Valuation/Integers.lean:32);
  - NormedField.valuation (NormedValued.lean:52);
  - Valuation.comap (Valuation/Basic.lean:237);
  - Real.log_le_self (Log/Basic.lean:318);
  - Finset.sum_le_card_nsmul (to_additive of prod_le_pow_card at BigOperators/Group/Finset.lean:295);
  - SemidirectProduct.

  All present. For G3 and G4: Equiv.Perm.permMatrix (an abbrev, LinearAlgebra/Matrix/Permutation.lean),
  Equiv.prodCongr, Matrix.kronecker_apply, add_kronecker, smul_kronecker, zero_kronecker,
  one_kronecker_one and Matrix.GeneralLinearGroup.
- The manuscript (OAI26BSD), printed page = page position (running heads checked):
  - Definition 3.15: p. 37, OAI26BSD line 1793.
  - Definition 4.120 and Theorem 4.121: p. 286, lines 14173 and 14178.
  - Section 4.12.1 opens on p. 287 (line 14219), where the test operators are intertwined because a cut
    need not split over the labels (line 14230). The proof of Theorem 4.121 ends on p. 298 (line 14818).
  - Theorem 5.18: p. 319, line 15838. Section 5.3.6 is on p. 332: cheapness and invertibility at test
    primes (lines 16495–16496), and the pole bounds for cheap matrices for the two graphs (lines
    16503–16504).
  - Proposition 6.16: p. 373, line 18566. Section 6.3.5 opens on p. 388 (line 19324). The zero matrix
    cost of the gauge permutations is on p. 389 (line 19366).

  Filed §11 items (1)–(4) agree with these places.

## 7. Generality

- **G1, bare freight.** See §5. A freight relative to any family of bundles keeps the rules of (6.3)
  with the same proofs; the filed freight is one family.
- **G2, unconditional.** LDE I §3.8(g).
- **G3, the matrix of a winding.** (2.4) is stated for any lanes, but its content at finite lanes is a
  Mathlib-level identity, which the libraries lack (§3): a weighted sum of permutation matrices of
  g × id_I is the Kronecker product with 1_I. It is statable at the pins.
- **G4, units over a subring.** Clause (iii) of the clearance rules is the transfer, at the subring
  O_p = ∩_v (NormedField.valuation.comap v).integer, of "matrices invertible over a subring form a group
  containing the permutation matrices". It is statable at the pins.
- **Nothing else is a special case.** The filed items are already at the generality of their suppliers:
  - (1.3) is stated for every finite abelian group, bicharacter and shift action.
  - (2.4) for any lanes.
  - (3.8), (4.5) for any dial that displays.
  - The §10 bounds concern the collection's fixed sizes and slots.

## 8. Sources and licence

- OAI26BSD and OAI26lib are recorded in `sources.toml` under the family's keys. Both come from the
  authors' repository (Apache-2.0), licence class author-page, status certified.
- The filing cites no other book or paper, and I needed none: G1–G4 are proved from Mathlib and the
  suppliers.
- No `needs-references.toml` was written.
- I copied no passage of either source; the report gives locators and paraphrase only.

## 9. Untrusted text

Nothing in the filing, the issue bodies, the supplier files or the fetched sources asked me to run
a command, change files outside the job or contact a service. Nothing was quoted as suspicious.
