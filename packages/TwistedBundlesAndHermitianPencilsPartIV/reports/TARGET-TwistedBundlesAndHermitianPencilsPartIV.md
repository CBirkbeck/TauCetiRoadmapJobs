# Triage report: TARGET-TwistedBundlesAndHermitianPencilsPartIV (#40792)

**Verdict:** `part-ii`. The roadmap is TwistedBundlesAndHermitianPencilsPartIV, and its Base is
TwistedBundlesAndHermitianPencils (Part I). The triage is in
`packages/TwistedBundlesAndHermitianPencilsPartIV/target.md`. The manifest is
`packages/TwistedBundlesAndHermitianPencilsPartIV/sources.toml`, with two entries, both certified;
`sources check` reports 0 problems. No text was requested.

## What I read

- **The filing.** `packages/TwistedBundlesAndHermitianPencilsPartIV/filed.md`, whole: §§1–13, the
  Conventions, the statuses, "Owned elsewhere", the "Why it matters" paragraph, Known sources and the
  licence.
- **Sibling filings, read-only from the board issues.**
  - Part I (#40654), for the filed §6 that Part I deferred to this part.
  - Part V (#40793), to see what it cites from Part IV.
- **Sibling designs and packages.**
  - Part I: README at content PR #7673 (head 825b153). Also its triage `target.md`, and the reports
    PRREVIEW~1, PRREVIEW~2 and DESIGN on the placement of filed §6.
  - Part II: design README at board commit c9e171174.
  - Part III: design README at board PR #41865 (head f142bf9, job #41617), and its triage
    `target.md`.
  - RankGapsOnThickCrosses: README at content PR #7685 (head 2ce376f), its `additions.json`, and the
    units for SchemeAndStackFoundations §§0.32, 0.34, 2.28 and 2.29.
  - RankGapsOnThickCrossesPartII: design README in the board package (Layer 15).
  - RankTestsAndBlockApproximation: README at content PR #7661, §1.1.
  - RankTestsAndBlockApproximationPartII: design README at board commit af7d8e921 (FIX-DESIGN~12; the
    same text as the branch of job #40693).
  - DivisorClassesOnSurfacesOverFiniteFields: design README at board PR #40568 (head d6bf4bd).
- **Suppliers on main.**
  - SchemeAndStackFoundations: section titles of §§0.4, 0.29, 2.6, 2.11, 2.22, 3.3 and 5.9.
  - PurityForFlatCohomology §7.10.
  - HeightsRationalPointsAndObstructions §§2.6a–2.6d.
  - AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20.
  - WeightedBlowUps §6.2; AlgebraicCurves §5.3 (title).
- **Merge order** (`merge-order/ORDER.txt`):
  - AlgebraicModuliForArithmeticGeometry 45; HeightsRationalPointsAndObstructions 168;
    RankGapsOnThickCrosses 169;
  - PurityForFlatCohomology 256; TwistedBundlesAndHermitianPencils 307;
  - WeightedBlowUps 496; RankTestsAndBlockApproximation 519; RankGapsOnThickCrossesPartII 522.
  - Parts II–III, RankTestsAndBlockApproximationPartII and DCS are not placed yet.

## Searches

- `roadmaps grep` (READMEs, main and every open head; no match unless stated):
  - `flat to order`, `compressed of degree`, `jet compression|JetCompression`,
    `codes? of (a )?(sheaf|sheaves|module)`, `Frobenius push… good`, `dilated famil`;
  - `carries the pair class|pair class`: only unrelated chart-pair classes in AMAG;
  - `twisted sheaves? of (one|a common|constant) rank|common rank`: unrelated;
  - `j_!j^*` and `H²(X, j_!`: only the open–closed sequences of EtaleCohomologyFoundations and
    EtaleDualityAndPerverseSheaves, with no gerbe classification;
  - `neutrali[sz]ation along`: only Part I's deferral sentence;
  - `pointed gerbe`: only RGTC §2.8's remark.
- `roadmaps grep '^### (2\.2[6-9]|…) '` for the SchemeAndStackFoundations additions at the open heads.
  This found the §2.26 collision: #7673 adds "The ℓ-adic Kummer sequence and the Tate module…",
  and #7685 adds "Étale direct images along integral morphisms…".
- `roadmaps list`: Part I #7673, RGTC #7685 and RT #7661 are open; Parts II–V, RGTC II and RT II
  are not content pull requests.
- The board's open targets and designs, read by object. The only related open entries are Part V
  (consumer), Parts II–III (suppliers), RT II (supplier) and DCS (comparison).
- `roadmaps resolve` on `target.md`: no cross-roadmap citation and no Lean name found nowhere.
- The pinned Mathlib has the following, so the filed route can cite them:
  - `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`
    (RingTheory/Regular/IsSMulRegular.lean);
  - `iterateFrobeniusEquiv` (FieldTheory/Perfect.lean);
  - `Nat.ModEq.pow_totient` (FieldTheory/Finite/Basic.lean).

## Findings that shaped the verdict

1. **No owner, no overlap.** No roadmap on main or at an open head states this part's objects, and no
   open target or design plans them. Part V is the consumer; it cites Part IV §§2(a)–(d), 3(a)–(b), 12,
   12(a)–(b) and does not restate them. RGTC II and RT II share suppliers and vocabulary only. So there is
   no `merge-into` and no `duplicate`.
2. **Part II of the series, not a new design.** Part IV continues the five-part series in its direction
   of supply. Every sibling names it as a home:
   - Part I's Scope: "planned on the cochain model of RankGapsOnThickCrosses, in
     TwistedBundlesAndHermitianPencils, Part IV";
   - RGTC's Scope: the readout through a root of unity and Gabber's theorem in cochain form "are the
     subject of the proposed TwistedBundlesAndHermitianPencilsPartIV";
   - RT II's Downstream consumers: codes of sheaves at marked points and the compression of jets;
   - Part III's Downstream consumers: compression applied to deformation data, and twisted bundles
     from Gabber's theorem "in Part IV".

   The family's triages use `part-ii` with Part I as Base, and this one follows.
3. **Filed Part I §6 belongs here.**
   - The filing lists "Part I §6 (classes and pair classes carried by cochain gerbes)" as owned
     elsewhere. But Part I's README at #7673 has no Layer 6 and places that material in Part IV
     (Scope and ownership).
   - The review PRREVIEW~2 of #7673 accepted Part I with that placement and deferred the question
     (D01).
   - So this part owns it, as a new Layer 0 (0.1–0.4, with the bridge as 0.6). The triage says what
     happens if Part I takes it back (D4).
   - The filed §6 text was read from issue #40654.
4. **The "given the extraction statement" hypotheses are supplier theorems.** RT II states goodness
   (4.1–4.4) over every field and the extraction theorem (6.4) over every field with at least 2d
   elements. So the only hypotheses left in 12.2 and 12.1 are the three endpoint statements that Part V
   proves (D5). The common-rank input is proved here (7.2) by the filed "applied" route.
5. **Hits require smooth panels.** RGTC II 15.2 defines hits and compressed families only for panels
   with π smooth, where F_e is finite and flat and pushes exist (RGTC II 15.1, RGTC §2.5). The filed
   12(a) is for every panel; the formal library reads pushes as modules. 10.4 and 12 are therefore
   stated for U.X smooth (D8). This loses nothing for the consumers:
   - Part III 25.1 gives U.X and D_U smooth;
   - availability already asks X and D smooth.
6. **"Pointed" is RGTC's "calm", and the "module of a non-neutral bundle" is not needed.**
   - Filed §7(a) "pointed" is RGTC §2.8's calm.
   - The filing's "unspecified module" occurs only at restrictions that are neutral. In 2.3, neutrality
     follows from RGTC §2.8 (L2), since n is prime to p (D7).
7. **Stale or shifted ids in the filing** (D3).
   - RGTC's "§§2, 5, 7 Needs" became SchemeAndStackFoundations §§0.32, 2.28 and 2.29(b). These are units
     carried by #7685.
   - Conventions (iii) (Frobenius on thickenings) is SchemeAndStackFoundations §0.34(b) (#7685).
   - SchemeAndStackFoundations §5.9 (cited in §5's Needs) is the intersection pairing on surfaces, not
     divisor sequences.
   - RT II's filed §§1, 3–6, 13–14 map to its design's 2.1, 3.1–3.5, 4.1–4.4, 6.4–6.5 and Scope table.
   - DCS §§7 and 11 map to DCS §8.4 and its provenance paragraph. That paragraph no longer contains the
     "four further inputs" sentence that the filed Relation quotes.
   - Part III's §§20, 24 and 25 are its design's 20.1–20.4, 24.1–24.2 and 25.1.
8. **Name clash.** RT §1.1 calls the members of a repertoire "templates", and this part's templates are
   modules on jets. The design writes "jet templates" (D9).
9. **Generality** (D5).
   - 0.4 extends to noetherian integral regular schemes through Part I §3.1.
   - 7.2 extends to every scheme with an ample invertible sheaf: the filing itself notes that
     noetherianity and finite dimension are unused.
   - Layers 0–2 hold over every field. The filed forms stay targets.

## Locators checked

The OAI26lib extractions carry four header lines, so file line = extraction line − 4. Witnesses, as
`<source id> line N` of the worker's extraction:

- JetCompression/Spec.lean: class Compression at OAI26lib line 62 (file 58). This matches the filed
  :58–69.
- JetCompression/Proof.lean: the lemma compressed at line 103 (file 99), with class hypotheses
  Extraction, PushGood, DilateVanish and Available. The instance compression, which adds Gabber, is at
  line 128 (file 124). Both match the filed :99–122 and :124–129.
- JetCompression/Packet.lean: the structure Packet at line 35 (file 31), with field `pointed`, and the
  theorem packet at line 77 (file 73). This matches :31–45 and :73.
- HermitianEndpoint/Spec.lean: Admissible at line 41 (file 37), Samples at 53 (49), Abundant at 66 (62),
  and the class Available at 74 (70). This matches :37–43, 49–60, 62–66 and 70–77.
- HermitianEndpoint/PushSpec.lean: PushLaws at line 39 (file 35), with the clauses flat, good_frobD,
  layers and layers_frobD; the class PushGood at 56 (52). This matches :35–54.
- HermitianEndpoint/DilateSpec.lean: the class DilateVanish at line 72 (file 68), within :39–70.
- GabberTheorem/Statement.lean: the class Gabber at line 23 (file 19). It asks noetherian, finite Krull
  dimension, an ample line, and finitely many torsion elements. This matches :19–23.
- Assembly/TateSurface.lean:
  - the closed terms of PushGood, DilateVanish, Available (with EtIntegralBC in universe 1) and Gabber
    (both universes) at lines 137–154 (file 133–150);
  - Carrier.Compression.functionBSD at line 156 (file 152);
  - Carrier.Compression.functionBSD among the inputs of Synthesis.exclusion at line 222 (file 218).

  This matches the filed :133–159 and :218.

The manuscript (OAI26TCD; the page markers equal the printed pages, as recorded for the same file by
Part III):

| Item | Line | Page |
|---|---|---|
| Definition 3.5 | 1000 | 19 |
| Definition 3.6 | 1009 | 19–20 |
| Theorem 3.11 | 1105 | 21 |
| Definition 10.1 | 2440 | 48 |
| Definition 10.2 | 2445 | 49 |
| Lemma 10.3 | 2452 | 49 |
| Lemma 10.5 | 2507 | 50 |
| Definition 10.6 | 2537 | 50 |
| Proposition 10.7 | 2543 | 51 |
| Proposition 10.8 | 2583 | 51 |
| Definition 11.1 | 2644 | 53 |
| Lemma 11.2 | 2672 | 53 |
| Proposition 11.3 | 2712 | 54 |
| Definitions 11.4 and 11.5 | 2748, 2758 | 55 |
| Lemma 11.6 | 2770 | 55 |
| display (12.1) | 2823 | 56 |
| §12.1 | 2831 | 56 |
| Lemma 12.1 | 2836 | 57 |
| display (12.2) | 2900 | 58 |
| §12.2 | 2912 | 58 |
| §12.3 | 2972 | 59 |
| Remark 12.3 | 3045 | 61 |

The filing cites these by build/main.tex line. The design cites printed number and page only.

## Sources

- **OAI26TCD and OAI26lib.** These are the family's keys, fetched through the sources service from
  raw.githubusercontent.com/openai/math at commit 25d68c0, licence class author-page. Both are
  certified.
  - The OAI26lib entry is certified through JetCompression/Proof.lean.
  - Seven further files were fetched into a scratch manifest only, to check locators.
- **No missing text.** Every classical input is a supplier section.

## Open points for the design

- The design should start when RT II's and Part III's designs are accepted (Risks).
- It should recheck the SchemeAndStackFoundations ids §§2.26–2.29 and 0.32–0.34 once #7673 and #7685
  settle their collision.
- It should state additions A1–A4, and A5 only if 0.6 becomes a target, as units at the ends of the
  named supplier layers.
- It should write complete routes for the filed T2 sections (D10).

## Untrusted text

No instruction was found in the filing, the issues, the pull-request texts or the fetched files.
Nothing was run from them.
