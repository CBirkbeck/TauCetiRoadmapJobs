# Triage report: TARGET-EllipticCurveTorsorPointsPartV (board issue #42647)

Verdict: **part-ii**, name EllipticCurveTorsorPointsPartV, base EllipticCurveTorsorPoints. The brief is
`packages/EllipticCurveTorsorPointsPartV/target.md`.

## What was read

- The whole filed text (`filed.md`, §§1–21 with the preamble, Known sources and licence).
- The triage brief of Part I (board branch of TARGET-EllipticCurveTorsorPoints,
  `packages/EllipticCurveTorsorPoints/target.md` there): its C1–C8 and G1–G5, which bind the
  family. Also its filed text, for the sections this part cites.
- The issue texts of Parts II–IV (#42644–#42646), for the sections cited here: II §§1, 3, 6;
  III §11; IV §§8, 21.
- The supplier briefs and filings on the board:
  - LocalDifferentsThroughEmbeddings (its C1, G1 and §§2, 4, 5, 8, 9 filed);
  - LocalDifferentsThroughEmbeddingsPartII (its G1–G4, filed §§1–2);
  - PressureLawsAndTaggedPacketsPartIII (its G1, G8, filed §6);
  - EllipticCurveEnvironments I–III (their C1, filed ECE §11, ECE II §§7, 14, ECE III §1).
- PressureLawsAndTaggedPackets (Part I) at open pull request #7656 (`roadmaps show`), and its
  board triage brief (branch DESIGN-PressureLawsAndTaggedPackets), for filed §§14, 16.
- TateShafarevichFiniteness on main (README: 3.1, Downstream consumers).
- Through the sources service: the manuscript OAI26TSF and thirty-one files of OAI26lib
  ShaFiniteness (list in the brief's Sources).
- The issue texts of SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741) and
  AmbientAbelianVarieties III–IV (#42679, #42680), for consolidation.

## Consolidation and duplication (searched by object)

- **Roadmaps on main and at the 434 open heads.** I ran `roadmaps grep -i` on "one field for all",
  "common field for all", SeedOutput, "prepared offset", "simultaneous uniformi", "unit trinomial",
  "torsion pole", "fresh prime", "Proposition 2.24", "Lemma 2.18", "One field for all switches",
  "Avoiding finitely many points", "ShaFiniteness/Spec", "Assembly/", "Initial/" and
  "Tensor/Interface". The hits are all unrelated:
  - Bers' simultaneous uniformization;
  - unit trinomials X^n ± X ± 1 in IrreducibilityCriteriaAndPrimeDivisors (a different object:
    those have unit coefficients; ours is X^n − wX − 1 with |w| < 1 at chosen primes);
  - "fresh primes" in RationalTwoTorsionTwoConverse;
  - a "torsion pole" in QSeriesPartitionsAndMockModularForms;
  - Proposition 2.24 and Lemma 2.18 of other papers;
  - CFSG `Assembly/` paths.
  No roadmap states arenas, switches, SeedOutput, the batch bound, the torsion pole or the
  reduction to seeds.
- **TateShafarevichFiniteness (main)** reduces finiteness of Ш to a period bound. Its 3.1 treats
  elliptic curves given that bound. Its "Downstream consumers" places the manuscript's Proposition
  2.24 (p. 40) and the last step of §30 outside it. So it owns no part of this target. It is the
  landing place of G5.
- **Board filings.** I grepped every `packages/*/filed.md` and `target.md` on the board checkout for
  ShaFiniteness folders (Spec, Jets, Switches, Op, Assembly, Tape, Initial, Ops, Tensor, Edge,
  Flags, Seed). Only this filing restates Spec, Jets/Arena, Switches, Op/VPlace and Assembly.
  - InterpolationAtRetainedPlacesPartV and ObstructionToMixingPartIII only *locate*
    ShaFiniteness/Initial/Produce.lean as a user of their goals.
  - ControlledPermutationNetworks cites Flags/Gate.lean, which this part does not restate.
- **Open targets without a board file** (issue texts read):
  - SmallSectionsOnAmbientAbelianVarietiesPartIII (#42741), §7, is a uniform enlargement by
    roots of unity with many residues. It is not the unit trinomial, the torsion pole or the
    batch of §§8–15 here, and it shares only LocalDifferentsThroughEmbeddingsPartII §2(k) as a
    supplier.
  - SmallSections I–II and AmbientAbelianVarieties I–IV restate the SAV folders.
  - ArcsAndDiscs I–III (titles and scopes) restate power series and discs.
  None overlaps.
- **Homonyms only:** SimultaneousFeasibilityOfPrices I's brief lists "the catalogue of
  EllipticCurveTorsorPointsPartV §18" as a homonym.

Conclusion: no duplicate and no merge. Part V continues Part I in the same direction, through
Parts II–IV, as Part I's brief expects (its Scope table). Hence `part-ii` on EllipticCurveTorsorPoints,
as for LocalDifferentsThroughEmbeddingsPartII and SimultaneousArithmeticRealizationPartV, whose
bases were likewise only triaged.

## Checks of the filed statements

### Against the formal library (OAI26lib, commit 25d68c0; extraction line = file line + 4)

- §20(b) is `reduceToSeed (approx : Seed.Approx) (bad : ∀ E, ∀ᶠ u in large, ¬SeedOutput E u) :
  MainStatement` (OAI26lib Spec/Main.lean, extraction lines 47–61). Its route is the filed one:
  - `exists_suitable`;
  - `timing` applied to `supplied`, `wide` and `bad E`;
  - `realize`, the private lemma of §20(a), at lines 25–40.
  The whole route runs inside one E, which is the basis of G4.
- `main` (ShaFiniteness.lean, extraction line 42, file line 38) is
  `reduceToSeed (@Seed.approx pads) Assembly.impossible`, with nine theory terms brought into
  scope, as filed.
- `Assembly.impossible` (Assembly/Top.lean, extraction lines 23–25, file lines 19–21) takes
  exactly the seven classes the filing names: `TapeTheory`, `FlagTheory`, `InitialTheory`,
  `OpsTheory`, `Tensorization`, `EdgeCollision` and `Access`.
- §1 matches `Arena` (Jets/Arena.lean): its nineteen fields are as filed (p good, P ≤ log p ≤ 2P,
  Unram, i, θ with unit and archimedean bounds, exc with cost ≤ L², E[D] ⊆ E(K), iso, b₁₅ of
  order 15, action constant along inertia outside exc). `Param.cap`, `lvl` and `allowance` are as
  in §1(a). The Lean calls the index `none` the "Fekete term", and the filing calls it the coarse
  term (C7).
- §§2–3 match `Switch`, `Hit`, `CanShift`, `Switch.Realizes` (mass ≤ #ev·2X^40, branch fraction
  ≥ 1 − 1/X), `Realizes.mono`, `Arena.target`, `Arena.Prepared` and `SeedOutput`. `VPlace` is
  the quotient of ring maps by equal norms, with `weight` the fraction of maps,
  `weight_pos`, `sum_weight_mul` and `sum_weight`. These are the laws of §3(a).
- §8(e) is `simultaneous` (Spec/Uniform.lean): ∃ w ∈ K and C with ‖e w‖ ≤ 1 at every pad,
  ‖e w‖ = padRadius at pads over S, and ‖g w‖ ≤ C. Its route uses `adelic_target` (Part II §1(c))
  and so the instance of the class of place data. The C is existential, which makes the
  archimedean clause trivial (G1). `rad_eq` gives rad = padRadius for Galois K.
- §15 matches `Source`, `Centered`, `Ready`, `Pole` and `Wide`, the last with `[Finite ι]
  [Nonempty ι]`, as filed: "nonempty finite family". `wide` follows the filed route (batch, the
  unramified primes U of K₀, T = {p} ∪ S ∪ U, `theta`, `pole`, `starter_exc`, `room`).
- §11 is `fresh` (Spec/Fresh.lean) with S ⊆ T, l ∉ T, 2 < l, through
  `Nat.forall_exists_prime_gt_and_modEq` with modulus (b(b+2))² and residue b + 1, as filed.
- §14 matches `above`, which is `(embC_surjective …).choose` (Spec/Lifts.lean), a global choice
  (C6). `action` (Spec/Action.lean) is ι⁻¹ ∘ auto(above σ) ∘ ι, as filed.
- The declaration names per file of C2 were read in the files (all thirty-one).

### Against the manuscript (OAI26TSF, paper.pdf at commit 25d68c0)

Printed page numbers equal page positions (running heads read on pp. 16, 37–40 and 599).
- The §2 setting (geometrically simple X/F with a symmetric bundle giving a principal
  polarisation) is p. 16 (OAI26TSF lines 749–751).
- §2.9, "A common field for all differences of multiples", is p. 37 (line 1834).
- Lemma 2.18, "Avoiding finitely many points", is p. 37 (line 1838), ending on p. 38.
- Definition 2.19 is p. 38 (line 1884); Definitions 2.20–2.22 are p. 39 (lines 1892, 1903,
  1928); Definition 2.23 is p. 40 (line 1937).
- Proposition 2.24, "One field for all switches", is p. 40 (line 1941). This agrees with
  TateShafarevichFiniteness, which cites it at p. 40.
- §30, "Proof of finiteness and applications", is p. 599 (line 29983).

The filing's "l.NNNN" numbers are build-text lines (C2). The differences of filed §21 agree with
these statements where I read them: Lemma 2.18 uses a root of unity and a hyperplane, against the
Lean's two-prime torsion pole; Proposition 2.24 has a unit θ in 𝒪_K^× of log house at most one,
and frequency f − O(P^−100).

### Recomputed by hand

- §6(b): log(2^d·P^(10B)) = X^10000·log 2 + 2·10^11·log X ≤ X^10100 = P^101.
- §6(c): log m ≥ 2^(10200t) ≥ P^101. Also log m < 2^(10200(t+1)) ≤ 2^(10300t) = P^103 exactly when
  t ≥ 102. Bertrand at n = ⌈e^P⌉ ≥ 512 gives P ≤ log p ≤ 2P.
- §7(a): d·n + 200Bt ≤ X^10000·6000100·X + 4·10^10·X ≤ X^200000 = cap.
- §11: with v = b + a²t′, v(v + 2) = a(1 + at′(v + b + 2)) (expanded). (l² − 1)(l² − l) =
  v²(v + 2)·l divides (v(v + 2))²·l, and ‖a²δ²l‖_q = ‖a²‖_q for q | b. Part I §11(b) holds for
  every p ∤ m, so possibly bad q ∈ S are covered.
- §16(b): 2(log q + P^110) ≤ P^111·(log q)/2 once P·log 2 ≥ 8.
- §16(c): P^111·(d + 1)·P^900 ≤ 2P^1111 ≤ P^2000.
- §18(d): W²P²/D² = X^(12000400 − 4·10^10) ≤ 1/D, and 4/D ≤ X^(−50B). The coarse bound is
  ≤ 2(1 + X^20√X) ≤ X^22. The twisted action changes heights only by torsion, since the cocycle
  of a twist killed by its period takes torsion values.
- §19(c): X^(−40) − X^(−10000) ≥ 1/(2X^40).
- §15(d): Σ_S 2L√L ≤ 2L^(1/4)·L^(3/2) once L ≥ #S⁴, and 2L^(7/4) + L ≤ L² for large L.
- §13 and §9(b) routes: the case splits (q ∈ V ∪ {l, l′} or not; the calm argument through law 2
  and §8(d) with p ∤ n) are complete.

I found no error in the filed mathematics.

## Corrections and generality (why each item of the brief)

- **C3, ExistenceOfInitialSquares.** `roadmaps show` gives "no roadmap … on main or in an open
  roadmap pull request". `roadmaps grep -i 'initial squares'` gives no match. There is no board
  package, and the issue and PR searches (`gh search`, read-only) found only #42647 itself. So the
  filed citation of its §23 points nowhere and must go.
- **C3, LocalDifferentsThroughEmbeddingsPartII §2(b) → 2(b′).** The filed §2(b) of that part
  says "idx(K, e) = e_𝔭" is a classical reading, "not a statement of the Lean". That brief's G3
  makes it final target 2(b′)(i), and the route of §8(e) needs exactly this. That brief's census
  of Part V omits §2(i), which §16(d) uses (rep_a).
- **C3, PressureLawsAndTaggedPackets §§14, 16.** At #7656 the README has layer ids. The board brief
  of that roadmap maps filed §14 to shadows with the zero criterion and §16 to calibration and
  destruction, which are README 5.3–5.4 and 5.7–5.8. 5.4 derives Z(ℚ) from a shadow, and 5.3 says
  Z(ℚ) is the Riemann hypothesis. 5.8 uses 5.4.
- **C5, (H2).** This follows from the last point and from TateShafarevichFiniteness's remark that
  the manuscript's inputs include the theorem on zeros of Dedekind zeta functions (OAI26ERH,
  Theorem 1.1). The family rule (SimultaneousArithmeticRealization I, PressureLawsAndTaggedPackets
  XII, RestrictionToSynchronizedIntervals VIII) is never to compose such a statement away, so (H2)
  stays a hypothesis everywhere.
- **G1.** `simultaneous` needs only an integral w with v_𝔭(w) = 1 above S; its C is free. Mathlib
  `IsDedekindDomain.exists_forall_sub_mem_ideal` (RingTheory/DedekindDomain/Ideal/Lemmas.lean,
  read at the pin) is the Chinese remainder theorem used. PressureLawsAndTaggedPacketsPartIII 3.6(d)
  already proves the one-prime case this way, and its G8 gives every number field. So the instance
  of the class of place data is not needed on the routes of §§8(e), 9, 15, 20.
  LocalDifferentsThroughEmbeddings 3.8(g) (its G1) proves the class anyway.
- **G2.** The filed proofs of §8(c)–(d) use nothing of ℂ or ℂ_p beyond the triangle or ultrametric
  inequality and |n| = 1. The Check in ℚ₂ (roots ±1 of X² − 1) shows |n| = 1 is needed.
- **G3.** The filing takes VPlace from "a file not stated by any text of this family". Its classes
  are the primes above p:
  - LocalDifferentsThroughEmbeddings 3.9(b) gives 𝔭_v = 𝔭_w iff the absolute values agree;
  - every prime is a centre, as in the route of PressureLawsAndTaggedPacketsPartIII 3.6(c);
  - n_𝔭 = e_𝔭 f_𝔭 embeddings induce 𝔭, by the addition (A1) to GlobalFields 0.4 that
    LocalDifferentsThroughEmbeddings requests;
  - Mathlib `Ideal.sum_ramification_inertia_eq_finrank` (RingTheory/RamificationInertia/Basic.lean)
    gives Σ e f = [K : ℚ]. The older `Ideal.sum_ramification_inertia` is deprecated at the pin.
- **G4.** `reduceToSeed`'s proof is per E. Part I 4.14(b), (d) and 4.17(c) give "finitely many
  twist classes" from "no twist of period m ≥ N killed by m". Part I 4.16(f) (its G5(f)) gives
  Ш_loc for W framed on E. The hypothesis then concerns one curve, not every curve.
- **G5.** Part I 4.16(g) (its G5(g)) gives Tau Ceti `WeierstrassCurve.sha` finite under (LE). The
  pinned Tau Ceti has `WeierstrassCurve.sha` and `sha_eq_shafarevichTateGroup`
  (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean, read).
- **C6.** `above` is a `.choose`, so the statements that depend on it are stated for every family of
  lifts, as Part I's G3 does.

## Additions

The filing requests none. G1–G5 need none: each is argued from Mathlib, Tau Ceti and sections
that the suppliers' briefs already plan.

## Census

- **Suppliers' census of this part.** LocalDifferentsThroughEmbeddings lists Part V citing
  §§1–4, 8, §2(b), §4(b), §8(b)–(c). LocalDifferentsThroughEmbeddingsPartII lists §§1–2, laws 2, 3,
  4, 8, 9, 10, §1(b)–(c), §2(a), (b), (f), (h), (k); §2(i) is missing (above).
  EllipticCurveEnvironments lists §§1, 11; Part II lists §§7, 14; Part III lists §§1, 1(e).
  Part I's brief lists Part V's citations of it. All agree with the filing.
- **Citers of this part.** None. I grepped by name on the board (every filing and brief) and in
  every roadmap (`roadmaps grep`). SimultaneousFeasibilityOfPrices only names a homonym.
- `roadmaps resolve` on the brief lists only LocalDifferentsThroughEmbeddingsPartII and
  ObstructionToMixingPartII as not found. Both are board packages with briefs, not yet roadmaps,
  as expected.

## Sources and licences

- OAI26TSF and OAI26lib were fetched through the sources service from openai/math at commit
  25d68c0. Both are certified with licence class author-page (the authors' own repository,
  Apache-2.0), and recorded in `sources.toml` (`sources check`: 0 problems). They have the same
  keys as the family's other manifests.
- The thirty further library files were read through a scratch manifest, to keep the package
  manifest to its two keys.
- No text was missing. No `needs-references.toml` was written.

## Suspicious text

None. The filed text, the issue texts, the READMEs and the fetched files contained no instruction
addressed to the agent.
