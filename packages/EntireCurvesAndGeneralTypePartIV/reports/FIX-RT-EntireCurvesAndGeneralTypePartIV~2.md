# FIX-RT-EntireCurvesAndGeneralTypePartIV~2: repair report

Reviews:

- RT-EntireCurvesAndGeneralTypePartIV~2a (accepted): small corrections C01 and C02, format notes N01 and N02.
- RT-EntireCurvesAndGeneralTypePartIV~2b (accepted): small correction C01, format note N01.

Neither review raises a finding (F…), and no two items overlap. Five items are applied and one is disputed (~2b/N01).

Files changed:

- `README.md`;
- one constructor name in `Suggested.lean`, `HasChain.step` → `HasChain.disc`, under ~2a/C02;
- one sentence of the `version_note` in `sources.toml`, also under ~2a/C02.

`metadata.toml`, `additions.json` (still `{"additions": []}`) and `design/plan.json` are unchanged. No section id, layer id or headline name changed.

## RT-EntireCurvesAndGeneralTypePartIV~2a/C01 (small correction) — applied

21.1, second Check: "an entire curve through every point (17.1, Checks)" → z ↦ [f(z)] is an immersion onto the cubic, every point is c·f(z_0), and the discs c·f(z_0 + Rz) have FS = R²·FS(f(z_0); f′(z_0)) > 0; points off h^ι = 0 exist. The 17.1 Check now requires g₂³ − 27g₃² ≠ 0, so the lattice exists.

Pattern: the 21.3 Check on the cubic ("neither theorem applies") gave no step for Theorem B. It now says that G = 0 meets the cubic in finitely many points (G ∉ I). So f has two non-proportional values off G = 0, and they are at chain pseudo-distance 0 through the discs f(z_1 + Rz(z_2 − z_1)), of length log((R + 1)/(R − 1)). The 17.4 Check (FS(f(0); R·f′(0)) = R²/4) concerns one point only and needs nothing more.

## RT-EntireCurvesAndGeneralTypePartIV~2a/C02 (small correction) — applied

Conventions, Sources: "the restated structure `Cone` (with `Cone.pts`)" → "the restated structure `Cone` (with `Cone.pts` and its fields for the equations and the smoothness condition) and the fields of `ProjectiveVariety` for the number M and for primality". This is the wording of EntireCurvesAndGeneralTypePartII and EntireCurvesAndGeneralTypePartIII, extended to the fields this Part shares.

Witnesses:

- `eqn` and `smooth` are fields of the development's cone (AAC26 AH/HyperbolicCones/Cone.lean, lines 21 and 24 of the worker's extraction).
- `M` and `isPrime` are fields of its projective varieties (AAC26 P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, lines 15 and 17).
- Its chain relation has constructors `refl` and `step` (AAC26 AH/HyperbolicCones/Chain.lean, lines 16–17).

Pattern: every declaration and field name of `Suggested.lean` was searched in the cached files of the alpoge-anon-claude repository.

- The search found one more shared name, the constructor `HasChain.step`. It is renamed `HasChain.disc` (it adds one disc to a chain). This also keeps it apart from the roadmap's "step k", the k-th field of the development's step structure. Nothing else refers to the constructor: the README, `chainDist` and Parts II and III never name it.
- The `version_note` of `sources.toml` said "No identifier or line of it is reused". It now reads "Apart from the names Cone, pts, eqn and smooth, the fields M and isPrime of a projective variety and a few statement lines the mathematics forces, no identifier or line of it is reused", the wording of Part II's manifest. The field is 863 characters long.

## RT-EntireCurvesAndGeneralTypePartIV~2a/N01 (format note) — applied

Needs line of 20.1 and Dependencies of Layer 20: "EntireCurvesAndGeneralType §§4.4, 4.5, 6.1, …" → "§§4.1, 4.4, 4.5, 6.1, …". Step 3 of the route of (62) calls F_χ(ξ) "a frame through χ(ξ)", a notion the base design defines in §4.1. The content repository's reader resolves the new id to base §4.1.

## RT-EntireCurvesAndGeneralTypePartIV~2a/N02 (format note) — applied

Step 3 of 19.2: "by Jensen's formula (Mathlib `AnalyticOnNhd.circleAverage_log_norm`, all of whose zero terms are nonnegative)" → "by Jensen's inequality at a nonvanishing centre (Tau Ceti `AnalyticOnNhd.log_norm_le_circleAverage_log_norm`), which is Jensen's formula (Mathlib …) with its zero terms, all nonnegative, dropped".

The name is added to the needs line, to the Layer 19 Dependencies, to the Tau Ceti contract (new bullet with its file and statement) and to the Scope sentence. At the pin: `TauCeti/Analysis/Complex/JensenFormula.lean`, `namespace AnalyticOnNhd` (no `TauCeti.` prefix). Its hypotheses are `AnalyticOnNhd ℂ f (closedBall c |r|)` and `f c ≠ 0`, and its conclusion is `Real.log ‖f c‖ ≤ circleAverage (fun z ↦ Real.log ‖f z‖) c r`. Step 3 uses it at c = 0, r = 1, doubled.

## RT-EntireCurvesAndGeneralTypePartIV~2b/C01 (small correction) — applied

Step 2 of (62): "A nonzero polynomial does not vanish on an open set (Mathlib `MvPolynomial.funext`)" → "… on a nonempty open set, which contains a polydisc, a product of infinite sets (Mathlib `MvPolynomial.funext_set`) … as φ is of class C² near pts". Also replaced on 20.1's needs line; the Mathlib contract gives file and statement.

At the pin, `MvPolynomial.funext_set` (`Mathlib/Algebra/MvPolynomial/Funext.lean`, line 59) takes R an integral domain, `s : σ → Set R` with every `s i` infinite, and agreement on `Set.pi univ s`. `MvPolynomial.funext` (line 85) asks for agreement at every point, as the review says.

Pattern: `MvPolynomial.funext` occurred nowhere else. The continuity of φ ∘ χ, which the step also asserts, now gives its reason: a supersolution is of class C² near every point of pts (EntireCurvesAndGeneralTypePartII §8.2(a)).

## RT-EntireCurvesAndGeneralTypePartIV~2b/N01 (format note) — disputed

The two texts list different uses, so they rightly name different parts. This README's bullet says who uses Theorems A and B. The base's bullet joins several uses: its §1(a)–(e), §1(i), §1(h) with §2(d), and the two theorems.

The filed consumer targets, read at TauCetiRoadmapJobs, show this:

- EffectiveBombieriLangAndLangVojta (#38169) lists "Theorems A and B of EntireCurvesAndGeneralType §1 (proved in EntireCurvesAndGeneralTypePartIV §21 …)" among its inputs.
- Its Part III (#38171) uses them in §16, and its Part IV (#38172) cites "EntireCurvesAndGeneralTypePartIV §21 for Theorem A" (§24).
- Its Part II (#38170) cites only EntireCurvesAndGeneralType §1 (§1(a) in its contracts) and §6, for comparison. It says its §8(b) "is not among the statements of EntireCurvesAndGeneralType and its Parts II–IV", and it cites no theorem of this Part.

So "EffectiveBombieriLangAndLangVojta and its Parts III and IV" is exact for the use stated here, and "Parts II–IV" would name a part that does not use them. Nothing changed. The base's broader list is right for its own bullet.

## Checks run

- **Elaboration.** `lake env lean packages/EntireCurvesAndGeneralTypePartIV/Suggested.lean` (from the content checkout): exit 0, about 1.1 s. Four warnings "declaration uses `sorry`" at lines 204, 231, 246 and 255 (the four headline theorems), no errors. No `TauCeti.*` module had to be built.
- **Signatures.** `#check @name` for all 22 declarations and the two constructors of `HasChain`, in one scratch copy elaborated once. The 22 elaborated types are identical, after whitespace normalisation, to those of the supplied `signatures.md`, and each matches its README statement. No binder was lost. The only change is the constructor name `HasChain.disc`, whose type is that of the former `step`.
- **Dependency check** (the brief's command), output:

      depcheck: 46 roadmaps, 153 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line. The counts were 45/152 in round 1. This round adds no supplier: the only new citation is base §4.1, and the base was already a supplier. The likely cause is the pull-request index, which now carries EntireCurvesAndGeneralTypePartIII as an open roadmap pull request.
- **Full gate** on a scratch copy (README, `Suggested.lean`, `metadata.toml`): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. `git=1` comes from the scratch copy not being a repository.
- **Reader check.** The content repository's needs-line reader (`gen_umbrella` `Tree.refs`) was run on a scratch tree: this README, the base design, and Parts II and III at their pull-request heads. It found 291 references and 0 unresolved. The changed lines resolve as written: the needs line of 20.1 gives own 18.1 and 19.1, then base §§4.1, 4.4, 4.5, 6.1, 6.2, 6.2, 6.5, Part II §§8.2, 8.3, 8.4, 8.4, 11.2, and Part III §§12.1, 12.6, 16.1, 16.6.
- **`roadmaps resolve`** on the README gives one lead, "EntireCurvesAndGeneralType §§1.1: no roadmap … on main or in an open pull request". The base is a board design, as before. Lean names found nowhere: none.
- **Sources.** No source was fetched or added, and no `needs-references.toml` was written. The cached AAC26 extractions (Cone.lean, Chain.lean, ProjVariety.lean) were read for ~2a/C02.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 20.1 | EntireCurvesAndGeneralType §4.1 | yes (board design, commit 69b1681) | yes | cones, pts, T_y, frames through a point |
| 20.1 | Mathlib `MvPolynomial.funext_set` | yes (pin) | yes | box with infinite sides; a polydisc in a nonempty open subset of ℂ^n |
| 20.1 (route) | EntireCurvesAndGeneralTypePartII §8.2 | yes (pull-request head) | yes | 8.2(a): φ of class C² near each point of pts; already on the needs line as §8.2(b) |
| 19.2 | Tau Ceti `AnalyticOnNhd.log_norm_le_circleAverage_log_norm` | yes (pin) | yes | f analytic near the closed disc, f(c) ≠ 0 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1 Check, nonsingularity | g₂ = 4, g₃ = 0; g₂ = 3, g₃ = 1 | 64 − 0 = 64 ≠ 0: a lattice exists (square lattice); 27 − 27 = 0: Y² = 4X³ − 3X − 1 = (X − 1)(2X + 1)², singular at (−1/2, 0), no lattice | the condition separates the two | added |
| 21.1 Check, every point | z_0 = 0, c = −1/2; the finite point (℘(z_0), ℘′(z_0), 1) | (0, 1, 0) = −½·f(0); FS(c·f(0); cR·f′(0)) = R²·(1/4), as in 17.4, Checks; a finite point is σ(z_0)^(−3)·f(z_0) | true | clause added |
| 21.1 Check, points off h^ι = 0 | h = Y_0 (h(x) = 1); h with a component in I_x | the zero set of y_0 meets the cone in one projective point; h(x) = Σ h_d(x) ≠ 0 forces some h_d ∉ (F), and by Bezout h_d^ι vanishes at finitely many projective points of the cubic | true | clause added |
| 21.3 Check, Theorem B on the cubic | G = X; R = 3 and R = 101 | X = 0 meets the cubic in at most 3 projective points; chain lengths log 2 ≈ 0.693 and log(102/100) ≈ 0.0198 → 0; d = 0 between non-proportional points off G = 0 violates hyperbolicity modulo G = 0 | true | sentence added |
| Sources sentence and manifest | all 22 Lean names and the fields | shared with AAC26: Cone, pts, eqn, smooth, M, isPrime; `step` renamed `disc`; not shared: count/r, naturalInProof_8/c, dim/dim_eq, homogeneous/isHomogeneous, ideal/I, relevant/exists_X_notMem, refl/scalar, HyperbolicModulo/IsHyperbolicModulo | sentence true | sentence and manifest corrected |
| 19.2 step 3 (Tau Ceti Jensen) | Ψ = 1 + z; Ψ = z − 1/2 | 0 ≤ m(log‖1 + e^(iθ)‖) = 0; log(1/2) ≈ −0.693 ≤ 0 = m(log‖e^(iθ) − 1/2‖), and Jensen's formula adds log 2 ≥ 0 for the zero 1/2 | true | citation added |
| 20.1 step 2 (`funext_set`) | n = 1, q = ξ, U′ = 𝔻; n = 2, q = ξ_1ξ_2; wrong variant `funext` | zero sets {0} and the two axes, empty interior, complement dense; `funext` needs agreement on all of ℂ^n and does not give the open-set statement | true | citation replaced |
| 20.1 needs line, §4.1 | reader check | §4.1 resolves to the base's "Cones" section | true | id added |

## For the maintainer

- `Suggested.lean`: the constructor `HasChain.step` is now `HasChain.disc`. No declaration name changed, and no other roadmap names this constructor (Parts II and III restate no `HasChain`).
- The base design's Downstream consumers bullet ("EffectiveBombieriLangAndLangVojta and its Parts II–IV are planned to use §1(a)–(e), … and the two theorems through EntireCurvesAndGeneralTypePartIV §21") joins the uses of several parts. EffectiveBombieriLangAndLangVojtaPartII uses only base §1 and compares with §6, so a later revision of the base could split the bullet. This README is not affected.
- Ownership against open pull requests: no construction or target was added in this round, so no new ownership check was needed.
- The base EntireCurvesAndGeneralType is still only a board design under review (commit 69b1681). This round adds one more citation of its §4.1.
