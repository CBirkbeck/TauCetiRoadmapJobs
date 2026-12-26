# Triage report: TARGET-SwitchActivationAndDetectionPartV

Verdict: **part-ii**, name SwitchActivationAndDetectionPartV, base SwitchActivationAndDetection. The brief is
`packages/SwitchActivationAndDetectionPartV/target.md`. This report records what I read, what I searched, what I
found, and why the verdict and the conventions follow.

## What was filed

Board issue #45543, read whole in `packages/SwitchActivationAndDetectionPartV/filed.md` (55 kB). It is Part V of the
six-part roadmap SwitchActivationAndDetection. It restates 21 files of the collection's Lean development in elliptic
and abelian forms, in four sections:
- §1, the primer, (a)–(i), with (H1) in (i);
- §2, cost, (a)–(e);
- §3, tracking, (a)–(f);
- §4, (H2), the activation theorem.

The filing names its suppliers as Parts I–IV of the roadmap, PreparationAtComplexPlaces I–III,
EllipticJetMatrixKitsPartII, TorsionGridTransferMatrices (and Part V), EllipticCurveTorsorPoints (and Part V),
AbelianTorsorPointsPartV–VI, TensorizationAndEdgeCollisions, ExistenceOfInitialSquares, and in words the roadmap of
flags and Gaussian families, the roadmap of board systems and ArithmeticSystemsOnShiftedLattices. It asks no
supplier for an addition.

No instruction in the filed text or in any issue, brief or file I read asked me to do anything outside this job.
Nothing was suspicious.

## Searches

### Duplication and ownership

- `roadmaps grep` over main and every open roadmap pull request, eight patterns:
  - "SwitchActivation", "PrimerTheory|primer class|Primer\(", "ActivationTheory|activation class|activation
    theorem", "ShaFiniteness/Activation|SF/Activation": no match anywhere;
  - "padded flag|printed flag|printFlag|base flag": only "base flag" of flag varieties (AutomorphicBundles README
    line 349, GeometricSatakeAndFusionPartII, SpringerResolutionAndCharacteristicCycles,
    BesselPoincareSeriesAndGramBounds), other objects;
  - "Ledge|ledge|floor flag|skid": only "ledger" and "knowledge" (case-insensitive substring hits), other words;
  - "Splice|splice|Transit|mist": only "transitive", "transition" (BelyiMaps, ProfiniteCohomology), other words;
  - "Tracks|tracking bound|realised shift": PressureLawsAndTaggedPacketsPartVI (b), PressureLawsAndTaggedPacketsPartVIII
    (c), SimultaneousArithmeticRealizationPartII 6.18, ObstructionToMixingPartIII 5.14, StrongPerfectGraphTheorem
    5.1, TrainTracks: other objects.
- Board packages: `grep` of every `packages/*/filed.md` and `packages/*/target.md` for the 21 file names under
  `Activation/` and `Act/`: only this package's filed text.
- Board issues (`gh issue list -R TauCetiProject/TauCetiRoadmapJobs --search … in:body`):
  - "Activation/Ledge": only #45543;
  - "Activation/Proof": #45545 (TSF-II, as the supplier of the abelian class), #46544 and #46540 (EJMK designs, as
    a consumer), #45539;
  - "primer class", "activation class": the family's issues and the PreparationAtComplexPlaces designs, each naming
    this part as the prover or as a consumer.
- I fetched and read the issues #45539–#45542, #45544, #45545, #46258, #46259, #45533, #45534, #45538, #45485–#45487,
  and grepped each for the file names above and for "Part V" and "SwitchActivationAndDetectionPartV". Only TSF-II
  names this part's files, and only as suppliers of the classes it takes.
- The merge order (`merge-order/ORDER.txt`, 647 lines): none of the family's names. TorsorPointsAndPairingIncrements…
  (line 174) is the older manuscript-level part on TSF. Its board package leaves switches, tensor models and flags to
  "the later parts of this family" (its target.md, "Not in this part" and Consumers).
- TateShafarevichFiniteness: on main it ends at 3.5. Its open revision #9248 (draft) adds two unnumbered Provenance
  subsections. Item (b) of the first names the arena step `ArenaTheory` in prose. No §4 exists, so the filed
  "TateShafarevichFiniteness §4(b)" is a phantom; the brief's Consumers names it in prose (C7).

### Libraries

- Mathlib and Tau Ceti at the pins: no tapes, scenes, plates, eyes, rank-lattice flags, vouchers or kits.
- For G2 I searched Mathlib for a comparison of a set average with the whole average
  (`setAverage*`, `average*`, `expect*` with `le`/`subset`). There is none. There are `setIntegral_le_integral`
  (`MeasureTheory/Integral/Bochner/Set.lean:739`), `average_eq` and `setAverage_eq`
  (`MeasureTheory/Integral/Average.lean:385, 402`), `Finset.expect_le_expect`
  (`Algebra/Order/BigOperators/Expect.lean:50`), `Finset.expect_eq_sum_div_card`
  (`Algebra/BigOperators/Expect.lean:367`) and `Finset.sum_le_sum_of_subset_of_nonneg`. Tau Ceti has no average lemma
  of this kind.

### Sibling and supplier briefs

- Parts I–IV: their triage briefs are on board main (`git show origin/main:packages/<Name>/target.md` after
  `git fetch origin main`; Part I through board pull request #46794). I took their id conventions:
  - Part I: minor id = filed §, so §3(a) is 3.3(a);
  - Part II: one section per filed clause, by a table (§1(b) = 1.2, (c) = 1.3, (d) = 1.4, (e) = 2.5, (h) = 3.8,
    (k) = 4.11, (l) = 2.12). Its C2 and its 1.4 route give the clip rule to GaussianFamiliesOfFlags §2(c)(8) and the
    Lipschitz rule to ContinuousRankLatticesAndFiltrationsPartIII §1.1(a). Its consumer line for this part reads
    "§1(b), (c), (d) (clip and Lipschitz rules), (e), (h), (k) and (l)";
  - Part III: 1.1 (§1), 1.2 (§2). Its consumer line for this part is §1(a), (g), (j), (k), §2(a)–(g). The board-main
    copy is identical to the one I read first;
  - Part IV: 1.1–4.4 by filed §. Its consumer line for this part is §1(a), (b), (d)–(f), (h)–(n), §2(a), (b), §3(a)–(c),
    §4(e), (f). Its N2 asks this part to cite the bandwidth items 3.3(c)(ii), (iii).
- Board briefs of the other suppliers (`packages/<Name>/target.md`): their C1 id rules and consumer lines.
  - PreparationAtComplexPlaces: L.k by filed §. Consumers include this part for §§1(c), (f), (g), 2(a)–(d).
  - PreparationAtComplexPlacesPartII: 1.1, 1.2, 2.3, 2.4. Consumer line "SAD V: §2(c)". Its N2 asks this part to cite
    1.1(a) for fog.
  - PreparationAtComplexPlacesPartIII: 1.1, 1.2, 2.3, 3.4, 3.5, 4.6. The headline is 4.6(c), under the flag class
    alone. Consumer line "SAD V: §1(a)–(h)".
  - EllipticJetMatrixKitsPartII: 1.1, 1.2, 2.3, 3.4, 3.5. The headline 3.5 (kits exist for all large u) has "no other
    hypothesis". Its C5 traces the kit into `activationTheory` of the collection's `main`.
  - TorsionGridTransferMatrices: 1.1, 2.2, 2.3, 3.4, 3.5, with (T-a)–(T-d) kept as labels "which SAD V cites".
  - EllipticCurveTorsorPointsPartV: 1.1–5.20; its 5.20 holds the description of the seven class arguments.
  - AbelianTorsorPointsPartV and AbelianTorsorPointsPartVI: by filed §.
  - TensorizationAndEdgeCollisions: tensor models are its §2(d) = 1.2(d); scale is its §1(a) (per Part IV's issue).
  - ExistenceOfInitialSquares: Layer 1 = 1.1–1.3.
- PreparationAtComplexPlaces' filed §2(b)(ii) and (iv) (`packages/PreparationAtComplexPlaces/filed.md`): the block
  rules the route of §1(a)(iv) quotes, as quoted.
- PreparationAtComplexPlacesPartIII's filed text cites its own §2(g) for "testO fixes the offset flag, being Tri and
  Rat". That is what this part's §1(a)(vi) takes.
- GaussianFamiliesOfFlags Part I (#46258), filed §2(c): "(8) f_* clip(x, a, b) = clip(f_* x, a, b)" for the induced
  map of a gap-contracting map, with source `Flags/Push.lean` (push_clip :136).
- ContinuousRankLatticesAndFiltrationsPartIII (open pull request #7443, merge order 7), §1.1(a): meet and join are
  1-Lipschitz in each argument under the sorting inequality.

## The library: files read and locators checked

All 42 restated files were fetched through the sources service at commit 25d68c0, each into its own scratch manifest
(author-page, OpenAI). Four first attempts got HTTP 503 and succeeded on retry. I also fetched `ShaFiniteness.lean`'s
users `ShaFiniteness/Assembly/Win.lean`, `ShaAV/SF/Assembly/Win.lean` and `ShaAV/SF.lean`. The located files
(`Gauge/Tilt`, `Arch/Params`, `Scale`, `Slots`, `Activation/{Primer, Pulse, Quiet, Interface, Bandwidth, Voucher,
Budget, Eligible}`, `ShaFiniteness.lean`) were already cached.

- No file contains `sorry`, `admit` or an axiom.
- No definition uses choice. `choose` occurs only in proofs: `Pad.lean` extraction line 81 (`choose_spec` in
  `height_padded`), `Follow.lean` line 29 (`he.choose` in the private `conditional`), `Shift.lean` line 93 (tactic
  `choose` in `Primer.shift`). `Classical.ofNonempty` occurs in the proof of `activationTheory` (`Proof.lean` line 50).
- `Launch.lean` line 16 sets `synthInstance.maxSize 4096`.

Every filed `file:line` lands on the declarations named, with extraction line = file line + 4. Witnesses (OAI26lib,
per file):
- `Ledge.lean` 26–205 → lines 30 (`ledge`) to 209 (`warp_rail`);
- `LedgeSize.lean` 18–47 → 22 (`count_tail`) to 51 (`dist_shelf`);
- `Pad.lean` 19–100 → 23 (`Blocks.Fits.add_sup`) to 104 (`padOffset_cap`);
- `Railing.lean` 20–57 → 24 (`warp_sup`) to 61 (`step_overflow`);
- `Path.lean` 17–95 → 21 (`Tape.Turn`) to 99 (`path`);
- `Endgame.lean` 21–24 → 25 (`warp_pool`), 28 (`endpoint`). These are the first lines only; the abelian range
  23–61 covers the whole file;
- `Display.lean` 21–61 → 25 (`exposes_raw`) to 65 (`pulse`);
- `Mount.lean` 25–105 → 29 (`FS.Exposes.simple`) to 109 (`mount`'s proof);
- `Primed.lean` 21 → 25 (`transported_unwarp`); 21–70 → 25 to 74 (`paths`); 87–91 → 91–95 (`primerTheory`);
- `Compile.lean` 21–124 → 25 (`work`) to 128 (`path_load`);
- `Exhibit.lean` 26–81 → 30 (`gauge_stable`) to 85 (`exhibit`);
- `Launch.lean` 26–141 → 30 (`rr`) to 145;
- `Canonical.lean` 22–105 → 26 (`ask`) to 109 (`Primer.canonical`);
- `FinishCost.lean` 22–61 → 26 (`White.paid`) to 65 (`Primer.test`);
- `Recenter.lean` 34–98 → 38 (`mist`) to 102 (`iris_cancel`);
- `Transit.lean` 27–65 → 31 (`Transit`) to 69 (`Transit.dist_bound`);
- `Splice.lean` 36–72 → 40 (`Leg`) to 76 (`splice`);
- `Beacon.lean` 21–50 → 25 (`baseFlag`) to 54 (`signal_base`);
- `Shift.lean` 33–83 → 37 (`raw`) to 87 (`Primer.shift`);
- `Follow.lean` 21–79 → 25 (`conditional`) to 83 (`Primer.tracks`);
- `Proof.lean` 14, 20–35, 40–47 → 18 (class arguments), 24 (`active`), 44 (`activationTheory`);
- located: `Gauge/Tilt.lean` 16, 24 → `C0` and the body of `tilt`; `Arch/Params.lean` 29 → `fog`; SAV
  `Arch/Params.lean` 30 → `fogV`; `Scale.lean` 15 → `scale`; `Slots.lean` 19 → `actSlot`; `Activation/Primer.lean`
  25 → `AtEnds`; `Pulse.lean` 25 → `Pulse`; `Quiet.lean` 25 → `Quiet`; `Eligible.lean` 224 → `mesh_large` (line 228);
  SAV `Voucher.lean` 65 → `mesh_large` (line 69);
- users: `Assembly/Win.lean` 30–46 → the instance `Access` taking `[ActivationTheory]` (line 34);
  SAV `Assembly/Win.lean` 32–46 → `AccessV` taking `[ActivationTheoryV]` (line 36); `ShaAV/SF.lean` 18, 20 → imports
  of `ShaAV.SF.Activation.Primed` and `…Proof` (lines 22, 24), 28–34 → `arenaTheory` (lines 32–38).

The collection's top theorem `main` (`ShaFiniteness.lean`, lines 42–52) takes `archTheory`, `primerTheory` and
`activationTheory Jets.nonempty_matrixKit`; it imports `Chi/Quiet` for the pulse class. This is the composition G1
states.

### Statements checked against the Lean

I read the 21 elliptic files whole, and in the abelian files the declarations named in the filed Twins paragraph.
Each filed statement matches its declaration, with the hypotheses filed. Points worth recording:
- §1(a)(ii) is the private `grade_approx`. (iv), (v) are `send_rail` and `send_overflow` through the private
  `total_bound` (hypotheses p′ ≤ p and i + p′ ≤ i′ + p) and `overflow_bound` (j + p′ ≤ i′ + p).
- §1(d)(v), (vi) carry the hypothesis `fine : P^(100A) ≤ N` and a switch (Step, Close depend on it). The two cases of
  Step are the two branches of `step`.
- §1(e)(iii) is the abelian `endpoint_dummy`, whose gate is `l.dummyGate` (the filing's exchange gate).
- The abelian `correlation` has the bound width/Y with `permV` (lines 94–109 of the abelian `Display.lean`).
- §3(b): `Transit` masks with `lowRows`, and `Bandwidth.lean` line 43 defines `highRows` as probe index below the
  band, so `lowRows` is probe index at least the band, as filed. `Workshop.high_rank` (line 72) is the rank 21/L².
- §4: the abelian `activationTheoryV` takes the kit in its field `activate d kit`, with no "for all large u".
- Dependencies: from the imports, §2's files import no §1 file; §3's import §2's `Compile`; `Proof.lean` imports
  `FinishCost` and `Follow` and the classes, and no §1 file. This is C1 of the brief.

### Arithmetic recomputed (C10 of the brief)

- §1(a)(ii). If j − i < k: fl(bin i) ≥ C0 + tilt(bucket(j − i)) ≥ C0 − r0(j − i)/k, and b ≥ −r0·p/k, so a ≤ fl + b;
  fl + b = max(−C0 + b, C0 + tilt(bucket(j − i)) + b) ≤ max(−C0 + b, a + 2r0/N). If j − i ≥ k: fl = −C0 and
  a ≤ C0 − r0 − r0·p/k ≤ −C0 + b, using r0 ≥ 2C0 and r0 ≥ 0. The bucket bounds follow from
  k·⌊pN/k⌋ ≤ pN < k·(⌊pN/k⌋ + 1) (`bucketStd_bounds`). Nothing else uses C0 = 10^20 or r0 = 64·C0, which gives G3.
- §1(b): 4C0²·(2/L³) ≤ 1/L² iff L ≥ 8C0² = 8·10^40.
- §1(h): 0.1·((L^(−0.1) + P^(−8A))² + 16/X) ≤ L^(−0.1).
- §2(b): for i < N/64, r0·i/N ≤ r0/64 = C0.
- §2(d)–(e): 64·(X + L⁴ + X^40) ≤ X^41; X^41 + 4C0/P ≤ X^51.
- §3(b): 0.1·scale·P·21/L² = 2.1·scale·P/L² ≤ scale·P/L; 2·(4C0 + r0)²·scale·P/L ≤ scale·P/L^0.06 = mist².
- §3(d): g = 200B·h, so √(h/g) = (4·10^10)^(−1/2) = 5·10^(−6). The address reading has size² = g/h, so its display
  has size² = 0.1·scale·200B = 4·10^9·scale, below (10^6)²·scale. 5·10^(−6)·0.09 = 4.5·10^(−7) ≥ 10^(−8).
- §3(f)(iii): dividing by scale·P = scale·X^100, 128·L^(−0.06) + 2·L^(−0.1) + 4·X^(−50) ≤ L^(−0.01) for L ≥ 10^90 and
  X ≥ L, since L^0.05 ≥ 10^4.5.
- §4 step (1): 21·L³ ≤ L⁴ for L ≥ 21.
- L = 100·log 2·t with t ≥ exp(10^100) is far above each threshold.

## The manuscript: locators checked

OAI26TSF (the PDF at commit 25d68c0, sha256 37b8295c…). Page positions equal printed pages: running heads at lines
28146 (563), 28354 (567), 28450 (569), 28500 (570), 28548 (571), 28597 (572), 28860 (577). Each statement was found
by title:
- Proposition 26.3 "Switches on one slot": OAI26TSF line 28214, p. 564, with (26.1) at 28226 and (26.2) at 28239.
- Lemma 26.6 "From half to full offset": line 28381, p. 567.
- Definition 26.7 "Floor on the coarse packet": line 28458, p. 569. Z∗ = Z ∨ H_fl, W = Z∗ + Λ/L, Ω = W + R at 28464.
  The strip of fraction O_g(L^(−3)) outside which the floor is below −C0 at 28466–28467.
- Lemma 26.8 "Varying the centers": line 28489, p. 569; (26.5) at 28495. Proof pp. 570–572: the relative rank
  O_H(1/a) + O(1/J) (28536), the 2g axis arcs (28561), P^(−8A∗) on Z∗ + R with the join contracting d₁ and
  O(P^(−4A∗)) (28575–28578), the floor score with O((1 + r0)δ) (28589).
- Lemma 26.9 "Degree before charging": line 28642, p. 572, with ≪ sP^(.6−.18/g) (28646); (26.8) at 28723 (p. 574);
  O(µL² + µP^(−A∗)) at 28750; the step with r0 = 64C0 and the first 1/64 of the columns at 28763 (p. 575).
- Part (2) of Proposition 26.3 is proved in §26.6 (heading at 28767, the argument at 28796–28804, p. 575).
- §26.7 "Expanding the same path at two centers": line 28854 (p. 576); (26.10) at 28868 (p. 577).

Every filed comparison with M2 agrees with these passages. The filed `l.` numbers are lines of the TeX source; the
filed l.27245 for Lemma 26.6 sits at OAI26TSF line 28381.

## Why part-ii, and not merge or duplicate

- **Not a duplicate.** No roadmap on main or in an open pull request, no board package and no other open target
  restates any of the 21 files or states the primer, the printed flags, the splice or the activation theorem.
- **No merge.** Every open target or design that names this part is a supplier or a consumer:
  - TateShafarevichFinitenessPartII takes PrimerTheoryV (§1(i)) and ActivationTheoryV (§4) as class arguments, by full
    name, and lists `SAV/SF/Activation/Proof.lean` and `Primed.lean` as their suppliers;
  - Parts I–IV, PreparationAtComplexPlaces I–III, EllipticJetMatrixKitsPartII, TorsionGridTransferMatrices and
    TensorizationAndEdgeCollisions name this part only among their consumers;
  - Part VI takes the activation class from Part IV as an argument.
- **Part II of the family's base.** It continues Parts I–IV in the one direction they point. Part IV states the
  classes and says Part V proves them. The family's earlier parts were triaged `part-ii` on the same base.

## Decisions in the brief, with reasons

- **C1, ids.** The minor id is the filed § (the family's rule). The layers follow the dependencies read from the
  imports: §1 and §2 are leaves, §3 needs §2, §4 needs §§2–3. The filed layering by place (one branch, the slot) would
  put a supply-free split inside §1 and join §2 to §1 by place only.
- **C3, C4, citations.** Each supplier is cited by its brief's ids. The two "known facts" go to their owners: the clip
  rule to GaussianFamiliesOfFlags §2(c)(8) and the Lipschitz rule to ContinuousRankLatticesAndFiltrationsPartIII §1.1(a).
  Part II's brief already assigns them there.
- **G1.** The three classes that (H1) and (H2) take are proved by PreparationAtComplexPlacesPartIII 4.6(c), Part IV
  4.4(f) and EllipticJetMatrixKitsPartII 3.5 (kits), all earlier in supply. The collection composes them in `main`. So
  the stronger statements (the primer and activation classes under the background classes alone) are supported, and
  the library's consumers need them.
- **G2.** The route of §3(f)(i) is the counting-measure case of a fact about every finite measure. The filed b ≥ 0
  follows from the other hypotheses.
- **G3.** The arithmetic of §1(a) uses only r0 ≥ 2C0 ≥ 0.
- **Not generalised.** The exhibition factor 64, the mesh, the band and the bill are parameters of the gauge and the
  voucher, and Part II's G3 already gives extraction at every ratio.
- **C9.** No headline is statable at the pins. The cores named are elementary and need only Mathlib.
- **C11.** TorsionGridTransferMatrices 3.5, TorsionGridTransferMatricesPartV and EllipticCurveTorsorPointsPartV 5.20
  are named in the filing, but no route uses them: the abelian kit is an argument and 5.20 describes classes.

## Sources

Both keys of the family were fetched into `packages/SwitchActivationAndDetectionPartV/sources.toml` by the service and
are certified (author-page; openai/math at 25d68c0, Apache-2.0). No text is missing; `needs-references.toml` is not
written. The 45 library files were fetched into scratch manifests only, under the one key OAI26lib.

## Notes

- Board main moved during the job. The Part II, III and IV triage briefs landed on board main (pull requests #46815,
  #46813, #46814) and Part I's (#46794). The brief follows their id tables.
- Part IV's brief lists clause letters (a)–(o) for its §1. The letters this part cites are those of its consumer line.
