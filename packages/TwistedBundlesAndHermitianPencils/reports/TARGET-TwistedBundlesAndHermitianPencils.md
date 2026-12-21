# TARGET-TwistedBundlesAndHermitianPencils: triage report

**Verdict: design.** Name `TwistedBundlesAndHermitianPencils`, no base, no owner. The deliverables are
`packages/TwistedBundlesAndHermitianPencils/target.md` and `packages/TwistedBundlesAndHermitianPencils/sources.toml`.
No text was requested, so there is no `needs-references.toml`.

## What was read

- **The filing.** The job brief shows only the start of the target, so the full text of issue #40654 was read
  from TauCetiRoadmapJobs. It has §§1–6, a Conventions paragraph (i)–(v), a "Relation to
  DivisorClassesOnSurfacesOverFiniteFields" paragraph and a comparison with the manuscript. It cites OAI26TCD,
  OAI26lib and roadmaps of the tree, and no book or paper.
- **The later parts.** Parts II–V (#40708, #40712, #40792, #40793) were read in full, to find which Part I
  ids they cite. Together they cite §§1(a)–(c), 3(a), 4(a)–(e), 5(b), 6, 6(b)–(d) and Conventions (ii) and
  (iii). None of them plans an object of Part I.
- **The two board designs this target touches.**
  - DivisorClassesOnSurfacesOverFiniteFields (DCS): design README of board PR #40568 at head ae0ab2d, and
    its triage `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`.
  - RankGapsOnThickCrosses (RGTC): design README of board PR #40878 at head 5908d4d, its triage
    `packages/RankGapsOnThickCrosses/target.md`, and the triage
    `packages/RankGapsOnThickCrossesPartII/target.md`.
- **Supplier READMEs on main** (content a47988c64), each section opened and read: SchemeAndStackFoundations
  §§2.22, 3.4, 5.1, 5.10; EtaleCohomologyFoundations §§0.7, 0.9, 0.11, F.0.4, F.3, F.6, F.10.2;
  MotivesAndAlgebraicCycles §§2.2, 2.7; EtaleDualityAndPerverseSheaves §1.3; WeilConjectures §7.12;
  PurityForFlatCohomology §§7.4, 7.9, 8.10; DeligneWeightsAndPurity §§0.12, 1.7;
  AlgebraicModuliForArithmeticGeometry §§4.1, 4.3, 4.20; AlgebraicModuliForArithmeticGeometryPartII §§0.1,
  2.1, 2.4, 2.5, 2.8, 2.12.
- **Sources.** OAI26TCD (paper.pdf) and the OAI26lib files listed in target.md, read from the fetched
  copies; KLE05 (arXiv math/0504020v1). The OAI26lib files were fetched one per scratch manifest and were
  only read, never built.

## What was searched

| Search | Where | Result |
|---|---|---|
| Tate module of the Brauer group (`T_ℓ Br`, `V_ℓ Br`, "Tate module of the Brauer") | main, open PRs | no owner |
| ℓ-adic Kummer limit (`lim Pic/ℓⁿ`, `ℤ_ℓ(1)` with `Br`) | main, open PRs | no owner; DCS §2.2 uses it inline in a route |
| "strong at ℓ", "curve-zero", "vanish on curves" | main, open PRs, board | only the filed Parts II–V |
| Frobenius germs, "sufficiently divisible" Frobenius | main | one unrelated hit (PadicDE RD.1.69) |
| pointed or relative gerbes, `H²(X, j_!…)` classifications | main, board | DCS §8.1 defines pointings and the relative class; no classification theorem |
| Brauer group injective at the generic point | main | PurityForFlatCohomology §7.9(b) |
| curve detection, `Num ⊗ ℚ_ℓ → H²` injective | main | WeilConjectures §7.12, finite fields only |
| `Pic⁰_red` an abelian variety, `ℓ`-divisibility of `Pic⁰` | main | curves only (JacobianChallenge); nothing for higher dimension |
| Tsen for curves, `T_ℓ` Brauer of a curve | main | no statement in this form |
| the word "Brauer" | open PRs (`roadmaps grep`) | #1813 (ProfiniteCohomology and class field theory: Brauer groups of fields), #2450 (SchemeAndStackFoundations), #2772 (K3 surfaces and ArithmeticKTheory), #1146 (RepresentationTheory); none states an ℓ-adic Tate module of the cohomological Brauer group of a scheme |
| ids dropped by open PRs | `roadmaps overlaps` for SchemeAndStackFoundations, EtaleCohomologyFoundations, AlgebraicModuliForArithmeticGeometry, its Part II, PurityForFlatCohomology, WeilConjectures | none |
| merge order | ORDER.txt | AMAG 45, ECF 56, DWP 88, MAC 107, EDPS 125, WC 148, PFC 254, AMAG II 304; SchemeAndStackFoundations on main; DCS and RGTC not yet listed |
| board packages under review | board index, board PRs | DCS and RGTC designs; RankGapsOnThickCrossesPartII and RankTestsAndBlockApproximationPartII triages share suppliers only |
| Lean carriers | Mathlib and Tau Ceti sources | `Sheaf.H`, `smallEtaleTopology`, `GmEtale`, `muEtale`, `TateModule`, `LineBundleClass`, `AlgebraicGeometry.IsProjective`; no pullback of `Sheaf.H` along a morphism of schemes |

## What was found, section by section

- **§1 (Kummer theory).** §1(a) is SchemeAndStackFoundations §2.22 `brauer_kummer_sequence` applied with
  `Br′(X)[n] = H²(X, 𝔾_m)[n]`; it stays as the corollary 1.1. The filing wrote §1(b)–(c) as an addition to
  SchemeAndStackFoundations §2.22. Nobody owns the limit statement, and DCS uses it without owning it. The
  triage makes it this roadmap's §§1.2–1.3 (D4). The Lean's strictness argument (OAI26lib
  `KummerCohomology/Tate.lean`) leaves out a Mittag-Leffler step, so the design must write that step out.
  At each level the lifts form a coset of the image of the connecting map from `H^{i−1}(X, μ_{ℓⁿ})`, and the
  transition maps carry these images onto one another.
- **§2 (curves and curve detection).** WeilConjectures §7.12 proves the classical injectivity only over a
  finite field. The filed restriction "algebraic over a finite field" enters 2.2 and 2.4 only through
  AlgebraicModuliForArithmeticGeometryPartII §2.12(b), which makes a numerically trivial line bundle torsion.
  Over a general algebraically closed field a weaker input suffices, `c₁(L) = 0` rationally. The triage
  states it as §0.1 and sketches its route:
  - a positive power of `L` lies in `Pic⁰` (AlgebraicModuliForArithmeticGeometryPartII §2.5; KLE05
    Theorem 6.3, KLE05 line 2498);
  - `(Pic⁰_{X/k})_red` is an abelian variety (KLE05 Theorem 5.4 and Remark 5.25, KLE05 lines 1788 and
    2417), and `Pic X` is its group of `k`-points (AlgebraicModuliForArithmeticGeometryPartII §2.4);
  - so `Pic⁰(X)` is `ℓ`-divisible and its `c₁` lies in `ℓⁿ·H²(X, ℤ_ℓ(1))` for every `n`.

  With §0.1, the Lean's lemma on subgroups of a finite-dimensional space (OAI26lib `CurveDetection`) gives
  2.2 unchanged.
- **§3 (the generic point).** PurityForFlatCohomology §7.9(b) gives injectivity of `H²(X, 𝔾_m)` into the
  generic point for every noetherian integral `X` whose strict henselizations are factorial, so for every
  regular `X` (§7.4). The filed hypotheses copy the Lean's class `Fld.Generic` (OAI26lib
  `FinitelyGeneratedFields/Generic.lean`) and become a Check (D3).
- **§4 (germs, the strong statement, pairs, the bound, the exclusion statement).** No roadmap states any
  of these. The filed §4(e) matches OAI26lib `SurfaceTate/Exclusion.lean` (`Exclusion`, `Bound`, `absBr`)
  in content. It is a different statement from the manuscript's Theorem 3.11 (OAI26TCD p. 21, OAI26TCD line
  1105), which DCS §8.4 states as J7. The manuscript's Lemma 3.1 and display (3.1) are OAI26TCD p. 18
  (OAI26TCD lines 928 and 940). Definitions 3.2–3.3 are OAI26TCD p. 19 (OAI26TCD lines 973 and 978). The
  Lean chooses `ν_n` and `F_n` noncanonically (`motion` in `KummerCohomology/Strong.lean`). The filing's own
  remark under §4(b) gives the canonical germ through models, so the README defines germs that way (D9).
- **§5 (bound ⇒ strong).** This matches OAI26lib `strong_of_bound` and `SurfaceStrong`. Nothing in the tree
  takes the strong statement as input outside Parts II–V. DCS's triage records the filed DCS formal route
  (filed DCS §11) as provenance only, and its design README never mentions the strong form. So the step
  "strong ⇒ `(C_ℚ)`" was left undischarged, and the triage adds it as 5.3 (D5).
- **§6 (cochain gerbes).** RGTC's triage hands this roadmap the readout of classes through a root of
  unity, pair classes and pointings, and forbids Part I §6 from feeding RGTC §2.7. RGTC §2.7(i) and (iii)
  already prove the absolute clauses for `ζ` the identity. §6 cites them and keeps only what is new. DCS
  §8.1 defines pointed gerbes and their relative class. The tree has no relative classification theorem,
  so the bridge becomes target 6.5 with §0.2 when the design can complete §0.2's route, and a Scope
  paragraph otherwise (D6).

## Why the verdict is design

- **Not a duplicate.** No roadmap on main, no open roadmap pull request and no board design states the
  ℓ-adic Kummer limit, `T_ℓ` of the cohomological Brauer group, curve detection over an arbitrary
  algebraically closed field, Frobenius germs, the strong statement, curve-zero classes, the bound, the
  exclusion interface or root-datum pair classes.
- **Not a merge into DCS.** DCS owns divisor classes over finite fields and states the manuscript's form
  (J7, §8.4). It records the Lean's route only as provenance. This roadmap states the Lean's interface,
  and its §5 replaces J7's role on a separate route. Merging would put a second, conditional route and
  a large étale-cohomological layer into a roadmap whose scope excludes them. The two cite each other
  in one direction only: this roadmap cites DCS §§1.1–1.3 and 8.1.
- **Not a merge into RGTC.** RGTC owns the cochain model and its triage assigned §6 to this roadmap.
- **Not a Part II.** No roadmap carries this roadmap's objects. It is the first of five filed parts, and
  Parts II–V are its continuation.

## Decisions recorded in target.md

- **D1.** New design. DCS and RGTC are suppliers; Parts II–V are consumers.
- **D2.** Ids `k.n` (filed letter `x` of §k is `k.position(x)`). Filed ids and Conventions (i)–(v) are
  frozen, because the later parts cite them. New ids 0.1, 0.2, 5.3 and 6.5 come after them.
- **D3.** §3 holds for noetherian integral regular schemes. §2 holds over every algebraically closed field,
  via §0.1. §1 and §6 stay on every scheme. §§4–5 keep the finite-field hypothesis.
- **D4.** The Kummer limit is owned (§§1.2–1.3), not an addition to SchemeAndStackFoundations, and its
  strictness step is written out.
- **D5.** New 5.3: strong ⇒ `(C_ℚ)` of DCS §1.2, so `Excl(p)` ⇒ SurfaceTate(p). The triage checked the
  route.
  - A Frobenius-fixed `y` maps to a fixed vector of `V_ℓ`.
  - That vector has a multiple in the torsion-free `T_ℓ`, which is fixed and so is 0 by strongness.
  - Then `y ∈ N(X)` by 1.3, which applies because `H²(X, μ_ℓ)` is finite (EtaleCohomologyFoundations §F.3).
  - Each `c₁(L_i)` in an expression of `y` is defined over a finite extension `F′`. Since `y` is fixed,
    `[F′:F]·y` is the sum of its Galois conjugates, which is the class of the norms (DCS §1.3(c);
    AlgebraicModuliForArithmeticGeometryPartII §2.8).
  - DCS §1.2 defines `(C_ℚ)` as equality of the span of `cl_X(Pic X)` with the Frobenius-fixed subspace,
    which is exactly what this gives.
- **D6.** The bridge becomes target 6.5 with §0.2 when §0.2's route is complete, and Scope prose otherwise.
- **D7.** DCS is cited by its design ids. The filed DCS ids §§1(a), 1(d)–(e), 2(a), 7, 9 and 11 do not
  exist in its design. RGTC is cited by §§0.3, 2.1, 2.2, 2.7 and 2.8. OAI26lib is cited by file and
  declaration. OAI26TCD is cited by printed number and page, never by `build/main.tex` line.
- **D8.** Statements write `H²(X, 𝔾_m)`, because the filing's untruncated `Br` clashes with
  SchemeAndStackFoundations §2.22 and with DCS.
- **D9.** Frobenius germs are defined canonically, through models.

## Sources

- **OAI26TCD and OAI26lib.** These keys are the ones the DCS design's manifest uses, and they were reused. They are
  certified on the author page (openai/math, commit 25d68c0, Apache-2.0). The PDF's page markers are its
  printed pages, which was checked against the theorem numbers above.
- **KLE05.** Fetched from arXiv as math/0504020v1, open repository, certified. The key is the one
  AlgebraicModuliForArithmeticGeometryPartII already uses for the same arXiv version, so it was reused.
  target.md cites the arXiv numbering and printed pages. The book chapter's numbering was not checked.
- No source needed a request. No shadow library or upload site was used.

## Untrusted text

The issue bodies, the board READMEs and the fetched sources were read as data. None of them contained
instructions about commands, credentials or network use.
