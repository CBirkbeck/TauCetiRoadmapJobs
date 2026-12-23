# Review of WindingQuotientsAndUniformTorsionBounds (pull request #7206 at 6a2a2c3)
**Verdict:** accepted

**Summary.** Accepted: the roadmap has no finding at this head. The removal of the gonality route (the former §§1.5, 6.1 and 6.2) leaves Merel's theorem resting on Parent's bounds alone, and that derivation is complete; the new comparisons with the Alpöge–Anonymous–Claude bounds are true as read in that repository at the cited commit and as recomputed. The statements of Layers 0 to 6 were recomputed or read against their sources again. There are one small correction and two format notes, none blocking, and two facts for the human reviewers, unchanged from the earlier reviews.

## C01 — `metadata.toml` does not say that the roadmap is core

The folder's `metadata.toml` holds the single line `topic = "math.NT"`. The repository README's section on filing a roadmap asks a roadmap in number theory to carry `core = true` after its topic, and workers that choose a roadmap for themselves pass over one without the key. The suppliers in the same area have it: the `metadata.toml` of EisensteinIdealAndRationalTorsion and of CharacterSumsOverFiniteFields on main read `topic = "math.NT"` followed by `core = true`. Adding that second line is the whole change.

## N01 — The References keep locators that no section cites after the removal of the former §§1.5 and 6.2

Rebolledo's entry lists "Remarks 1, 2 and 4", and only Remark 1 is cited (§5.5); Remark 2 was the locator of the removed Kamienny–Mazur section. The Kamienny–Mazur entry is now cited by no *Source:* line, only named in the last Check of §6.1. Trim the list of Rebolledo's remarks, and either keep the Kamienny–Mazur entry as the reference for that Check or say there which statement of it is meant.

## N02 — Two of the three names of the Alpöge–Anonymous–Claude statements are not the declarations' names

In Scope and ownership (lines 1394–1397), `TorsionConjecture` is the file and namespace; the statement that carries the bound is `TorsionConjecture.Torsion`, with the bound `TorsionConjecture.TorsionPoints.bound`. `EllipticTorsionPolyBound` is written without its namespace `EllipticTorsionPolynomialBound`, while the third name is written with its namespace. A reader who searches the repository for the names as written finds the second only as a file. Writing all three with their namespaces would settle it.

## Previous findings

The previous review (at `7ccf6b7`) had no finding, small correction or format note open. Its three repaired items at this head:

- R01 of the second review — still repaired: the last Check of §4.4 reads "no intervals satisfy the hypothesis with `a = 1`, since `|A| ≥ p` is impossible … holds exactly for the primes `p ≥ 5519`"; recomputed (table).
- C01 of the second review — still repaired: "for `p = 3` it forces `ab < 1.44`, hence `|A| ≥ 3/a > 2`".
- N01 of the second review — moot: §1.5, whose source line it asked for, is removed at this head, and nothing cites it any more (§§1.2 and 1.3 are the only users of the Hasse bound in the Tau Ceti contract).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 symmetric powers along sections | `d = 1, 2`; Parent §4.12 | `σ₁ = q₁+⋯+q_d, …, σ_d = q₁⋯q_d` are the coordinates at `∞^{(d)}` (`Parent1999` lines 962–964); `𝔽₂[[t₁+t₂, t₁t₂]]` at `d = 2` | holds | none |
| §0.3 cotangent formula | Parent Lemme 4.15 | source: `a₁dσ₁ − a₂dσ₂ + ⋯ + (−1)^{d−1}a_d dσ_d`; README: `Σ(−1)^{r−1}a_r dσ_r` | agree | none |
| §1.1 cuspidal property | `d = 1`, `p = 5, 7, 11, 13`; DKSS Lemma 1.5 | orbit of irrational cusps has `(p−1)/2 > d` points iff `p > 2d+1`; `C(1,p)` for `p ≥ 11` from EisensteinIdealAndRationalTorsion §8.8 (orders `2,3,5,7` only) | holds | none |
| §1.2 reduction bounds | `ℓ = 3, f = 1`; `ℓ = 2`; Parent Prop. 1.3 and remark | `7`, `4`, `∣ 8`, `∣ 2`; every case `≤ 2(1+ℓ^f)`; source bounds: Weil, `4`, `1+ℓ^d` or twice it, `ℓ^d − 1` | holds | none |
| §1.3 closed fibre of `X₁(p)^{(d)}` | `(ℓ,d) = (3,3),(3,4),(3,5),(2,3)`; `p = 7`, `ℓ = 2` | least primes above the bound: `41, 101, 277, 17`; `2³ ≡ 1 mod 7`; DKSS Lemma 1.9 gives the same two conditions | holds | none |
| §2.1 winding element | sign; `p = 11` | DKSS Def. 2.1: `e = π(−{0,∞})`; Merel's formula: `s(3,11) = 3/22`, `e•ξ(3) = 1/5`; §4.3 with `T₂ = −2`: `−5·e•ξ(3) = −1` | agree | none |
| §2.2 winding ideal and quotient | Parent §3.8, Lemme 3.10; `N = 22` | source: `A_e ∩ R_f = 0` when `⟨e,f⟩ ≠ 0`, `⟨e,B_D f⟩ = ⟨e,f⟩/D`; `X² + 2X + 2` has roots `−1 ± i` | holds | none |
| §3.1 integral duality | Parent Thm. 4.2; `N = 11` | source: `Tan₀(J₀(N)/ℤ[1/N])` free of rank one over `𝕋 ⊗ ℤ[1/N]`; pairing `(n, cω) ↦ nc`; with `a₂`: image `2ℤ[1/11]` | holds | none |
| §3.3 criterion | Parent Thm. 1.6 = 4.17 | source: same equivalence and condition 3 with `s·d` operators, `s` least prime `≠ p` | agree | none |
| §3.4 residue classes | `N = 11`, `ℓ = 3`; DKSS Cor. 4.3 | `#X₀(11)(𝔽₃) = 3+1−(−1) = 5 = #X₀(11)(ℚ)`; torsion injects for `ℓ` odd | holds | none |
| §4.1 Merel's formula | `r = 1, 2` | rows `(0:1),(0:1),(0:2),(1:2)`; `T₂{0,∞} = 3{0,∞} + {1/2,1}`; direct form differs by `{0,1} = 0` | holds | none |
| §4.2 chord formula | `p = 11`, `p = 5`; DKSS Lemma 6.10 | `k_* = 10,5,7,8,2,9,3,4,6,1`; `ξ(2)•ξ(3) = −1`, `ξ(1)•ξ(2) = 0`; `0` at `p = 5`; source formula identical | holds | none |
| §4.3 first formula | `p = 11`, `n = 2, 3`, all `k` | both give `0,0,−1,−1,0,0,1,1,0,0` | holds | none |
| §4.4 statement (`exists_mul_eq_neg_one_of_intervals`) | all interval pairs, 11 moduli; Parent Lemme 5.3 | largest `|A||B|/q^{3/2}` without solution `1.056` (`q = 25`), others `≤ 0.95`; source constants `8`, `8√2` | holds | none |
| §4.4 Checks | `p = 67, 71`; `p = 5`; `q = 9` | `66² < 8·67^{1.5}`, `70² > 8·71^{1.5}`; defect `6/5`; `S(1,3;9) = 0`, `S(3,3;9) = −3`; threshold `5507` fails, `5519` holds | holds | none |
| §4.4 Kloosterman inputs | `k ≤ 9` dyadic; `q = 9, …, 125` odd | `max |S|/2^{(k+3)/2} = 0.9997`; `max |S|/(2√q) = 0.9997` | holds | none |
| §4.5 constants and Checks | `D = 2`; Merel's hypothesis, `d ≤ 2000` | `64(520/519)⁴ = 64.49 < 65`; the least `p` satisfying Merel's hypothesis is at least `2094` times `4160d⁶`; `D < (65D⁶ − 7)/6` | holds | none |
| §4.6 table (`oesterleMatrix_rank`) | 23 pairs, every `u`; `M ≤ 23`, `d = 3` | rank `d` over `𝔽₃` always; `M = 23` fails only at `u = 3` (rank `3` over `ℚ`); every prime `5..19` fails; DKSS table identical | holds | none |
| §5.1 | `d = 25, 26, …, 4999` | `65·52⁶ = 1.285e12 < 2.542e12`; `65·50⁶ = 1.016e12 > 8.47e11`; implication true for all `d ≥ 26` tried | holds | none |
| §5.2 | `2dM_d` against `(3^{d/2}+1)²` | `174, 296, 410` against `38.4, 100, 275.2`; `516 < 784` at `d = 6`; smaller for `6 ≤ d ≤ 25`; DKSS Cor. 6.8 | holds | none |
| §5.3 | all 87 pairs | counts `28, 37, 22`; `A⁽²⁾` has rank `d` over `𝔽₃` except `(3,43)`, `(3,73)` (rank 2) and `(4,109)` (rank 3); `A⁽³⁾(4,109)` rank 4; ranks over `ℚ` as stated | holds | none |
| §5.4 | products; DKSS Lemmas 5.4, 5.6 | `(X+2)·octic` and `(X²+3X+1)·Q` multiply out to the stated nonics; Lemma 5.4 excludes `73` at `d = 3`; Lemma 5.6 covers `19 ≤ p ≤ 2281` | holds (ranks over `𝔽₂` not recomputed) | none |
| §5.5 `oesterle_bound`, `prime_le_thirtySeven`, `merel_prime_bound` | `d = 1..5`; `d ≤ 4999` | `38.39, 100, 275.18`; largest primes `37, 97, 271`; `37 < 2¹²`; `(3^{d/2}+1)² < d^{3d²}` | holds; DKSS Thm. 6.1, Merel's Théorème | none |
| §6.1 `parent_bound` | `d = 1`; `d ≤ 299`; proof steps | `8320, 16640, 188082`; `2(1+ℓ^d)` below each bound; `p^{n′} < C²(sd)⁶`, `p^{n−n′} ≤ ℓ^d − 1`; Parent Cor. 1.8 identical | holds | none |
| §6.2 `torsion_card_le` and its new Check | `d = 1, 2, 3, 4, 5, 6, 8`; `d ≤ 1999` | `log₂` of the bound: `323.5, 516.7, 643, 1532, 3946, 10167, 74066` against `2^{2d+7} = 512, 2048, 8192, …`; `96d·3^d < 2^{2d+7}` (`7776 < 8192` at `d = 3`) | holds | none |
| §6.3 `merel_uniform_boundedness` | derivation; new Check | follows from §6.2 alone; `T₄(64³⁰⁰) = 2^{2^{T₂}}`, `T₂ = 2^{2^{2^{1800}}}`; `2d+7 < T₂` for `d < T₂/4` | holds | none |
| Summary and Scope, the three comparison bounds | the repository at commit `d4095ec` | `const 4 = 2^2^2^2^(64^300)`, exponent `1080`; `bound g d = (ack 6 (g+9)·d)^{ack 6 (g+9)}`; `LargeImageAbove (2^2^2^20)` with `c·d⁴ < p` | as stated | N02 |
| Scope, `P(d) < 2^{2^{2^{20}}}` | `d ≤ 2^{2^{20}−1}` | `log₂ P(d) ≤ 2 + 1.585d ≤ 0.79·2^{2^{20}} + 2` | holds | none |
| Lean binders | 13 declarations, no `variable` | every hypothesis in its own signature; `d = 0` vacuous (`finrank ≥ 1`); `hsize` is `C′²q³ ≤ (mn)²` | agree with README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 0.4 | RelativeJacobiansAndIntegralCurveModels §1.6 | yes | yes | |
| 0.3 | RelativeJacobiansAndIntegralCurveModels §§1.7, 2.2 | yes | yes | |
| 0.3, 3.1, 3.5 | JacobianChallengePartII §§1.2, 2.2 | yes | yes | |
| 0.4 | ModularCurvesPartII §13.2 | yes | yes | |
| 1.1 | ModularCurves Layer 10; AdelicImagesAndModularCurves §6.3 | yes | yes | |
| 1.2, 1.3 | EllipticCurves Layers 3, 4 | yes | yes | Hasse bound; reduction and components |
| 1.2 | NeronModelsAndSemistableAbelianVarieties §§2.2, 6.5–6.6 | yes | yes | |
| 1.2, 2.4, 3.4, 3.5 | RelativeJacobiansAndIntegralCurveModels §4.2 | yes | yes | read: prime-to-`p` injectivity, and all torsion when `e < p − 1` |
| 1.3 | ModularCurves §§10.1–10.3, 10.5; ModularCurvesPartII §6.3 | yes | yes | |
| 1.4 | ModularCurvesPartII §§2.1–2.7, 3.1–3.7, 4.1, 5.2–5.3; ModularCurves §0.10 | yes | yes | |
| 1.4 | EisensteinIdealAndRationalTorsion §7.1 | yes | yes | prime level |
| 1.4 | NeronModelsAndSemistableAbelianVarieties §§1.2–1.3, 2.2 | yes | yes | |
| 2.1 | ModularSymbolsPadicLFunctions §§0.2, 0.6–0.8, 1.1, 1.2 | yes | yes | |
| 2.1 | ModularCurvesPartII §§6.1, 7.2, 13.2, 14.12 | yes | yes | |
| 2.1 | EisensteinIdealAndRationalTorsion §§1.4, 4.1 | yes | yes | read §4.1: path from `∞` to `0`, `n·e` integral |
| 2.2 | ModularCurvesPartII §§7.5–7.6, 9.4, 13.3, 13.6, 16.2; ModularForms Layers 3, 5 | yes | yes | |
| 2.2, 2.3 | HeightsRationalPointsAndObstructions §§1.0, 1.7 | yes | yes | |
| 2.2, 2.3 | EllipticCurveModularityPartII §§6.0d, 6.0e | yes | yes | read §6.0e: any level, trivial character, `L(f,1) ≠ 0` |
| 2.3 | ModularCurvesPartII §§16.2, 16.5–16.6 | yes | yes | |
| 2.4 | ModularCurves Layer 10; ModularCurvesPartII §§6.1, 13.2–13.4, 13.6, 16.2, 17.2 | yes | yes | |
| 2.4 | KatoEulerSystems §7.9; ModularIwasawaMainConjecturesPartII §8.7a | yes | yes | |
| 2.4 | ModularSymbolsPadicLFunctions §§0.5–0.8 | yes | yes | |
| 3.1, 3.5 | ModularCurvesPartII §§4.8, 5.2–5.3, 6.1, 7.2, 7.5–7.6, 13.2–13.3, 13.6, 13.7 | yes | yes | |
| 3.2 | NeronModelsAndSemistableAbelianVarieties §§1.2–1.3, 6.4d | yes | yes | |
| 3.4 | ModularCurvesPartII §9.8 | yes | yes | |
| 3.5 | ModularCurves §§10.1–10.5 | yes | yes | |
| 4.1 | ModularSymbolsPadicLFunctions §§0.2–0.3; ModularCurvesPartII §14.12 | yes | yes | |
| 4.2 | ModularCurvesPartII §§6.1, 14.11 | yes | yes | |
| 4.4 | CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5 | yes | yes | §7.5 read at this head: Salié for odd `p`, dyadic bound `2^{(k+3)/2}` for `mn` odd |
| 5.4 | ModularSymbolsPadicLFunctions §§0.2, 0.3, 0.5 | yes | yes | |
| 6.2 | EllipticCurves Layer 2 | yes | yes | torsion and `E[m]`; gives two cyclic factors |

Downstream use: Merel's theorem (§6.3, `merel_uniform_boundedness`), 6 clauses: number field of degree `≤ d` → Mathlib `NumberField`, `Module.finrank`; elliptic curve → `WeierstrassCurve`, `IsElliptic`; torsion points → `Affine.Point`, `IsOfFinAddOrder`; finiteness → the pinned Tau Ceti Mordell–Weil file; prime divisors bounded → §5.5; `p`-primary exponent bounded with two cyclic factors → §6.1 and EllipticCurves Layer 2 (through §6.2). Stated in `Suggested.lean`.

Downstream use: Oesterlé's theorem as `C(d, p)` (§5.5), 8 clauses: `X₁(p)` over `ℤ[1/p]` with cusps → ModularCurves Layer 10 and §1.3; `X₁(p)^{(d)}(ℚ)` → RelativeJacobiansAndIntegralCurveModels §1.6 and §0.4; `C(d, p)` → §1.1; rigidity → §0.1; finite winding quotient → §§2.2–2.3; criterion at `ℓ = 3` → §§3.3–3.4; independence → §§4.5–4.6; remaining pairs → §§5.3–5.4. Not statable at the pins (no integral modular curve carrier); the module docstring says so, and its consequence for elliptic curves is `oesterle_bound`.

Downstream use: Parent's bound (§6.1, `parent_bound`), 5 clauses: reduction types → §1.2; quotient lemma → §1.4; criterion at level `p^{n′}` → §§3.3–3.4; independence → §4.5; inverses in intervals → §4.4 (CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5). Stated in `Suggested.lean`.

- Source locators checked against the texts this round: 31, in DKSS (arXiv v2: Lemmas 1.5, 1.7, 1.9, Definition 2.1, Theorem 2.2, Corollary 4.3, Lemmas 5.4–5.6, Theorem 6.1, Proposition 6.2, Lemma 6.7, Corollary 6.8, Lemmas 6.9–6.10, Proposition 6.11 and the table), Parent 1999 (arXiv: Proposition 1.3, Lemme 1.4, Théorèmes 1.5–1.6, Proposition 1.7, Corollaire 1.8, §3.8, Lemme 3.10, Théorèmes 4.2, 4.9, 4.17, Lemme 4.15, Lemme 5.3) and Merel 1996 (author's page: the Théorème, Lemmes 4 and 5); the three files of the Alpöge–Anonymous–Claude repository at the cited commit, with its licence file.
- Library declarations opened at the pins: 6 Tau Ceti files (`maninSymbol` and its three theorems, `periodMap_injective`, `dedekindSum`, `kloostermanSum`, `hasse_bound`, the Mordell–Weil file) and 10 Mathlib files (`Ideal.sum_ramification_inertia`, `MvPolynomial.esymmAlgEquiv`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `ZMod.dft`, `WeierstrassCurve.IsElliptic` among them).
- Cross-roadmap citations: every cited section of the 15 supplier roadmaps exists on main (CharacterSumsOverFiniteFields §7.5 at this head); five were read in full.
- Dependency check: `depcheck: 91 roadmaps, 384 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The citation-form check on the *Needs:* lines printed `0 problem(s)`. The worker's automatic checks all passed.
- `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else; the 13 elaborated signatures were compared with the README. `merel_uniform_boundedness` follows in one term from `torsion_card_le`, and its docstring says so.
- No change outside the two folders of the pull request and its fingerprint record. Title and description agree with the head: the Kamienny–Mazur theorem and its declaration, the gonality supplier and the renumbering of Layer 6 are all stated or implied correctly, and the supplier list matches.
- Overlap check: read EisensteinIdealAndRationalTorsion, EllipticCurveModularityPartII, EllipticCurvePeriodsAndModularParametrizations; shared objects and owners: the winding element at prime level (EisensteinIdealAndRationalTorsion §4.1, cited), prime orders over `ℚ` (its §8.8, cited in Checks), the winding quotient of the new part and rank zero for `A_f` (EllipticCurveModularityPartII §§6.0d–6.0e, cited). No roadmap on main or open states the polynomial torsion bound or Merel's theorem.
- Filed text: none found.

Source independence: 16 passages compared with 3 sources (DKSS, Parent 1999, Merel 1996), none shared beyond formulas and statements of a dozen words; largest share DKSS, on 22 of the 31 Source lines; contents compared with DKSS and Parent 1999: independent (Layer 6 now holds Parent's bound, the explicit bound and Merel's theorem, an order the *Needs:* lines force: §6.2 needs §§5.5 and 6.1, §6.3 needs §6.2).

Research link: the headline targets are Merel's uniform boundedness theorem (Merel 1996), Oesterlé's bound as proved by Derickx–Kamienny–Stein–Stoll (2023) and Parent's effective bounds (1999); the README's overview compares them with the polynomial bounds of the Alpöge–Anonymous–Claude Lean proofs (2026). This rests on the README's sources, read at their locators.

Scope: mainstream mathematics — Merel, Invent. Math. 124 (1996); Parent, J. reine angew. Math. 506 (1999); Derickx–Kamienny–Stein–Stoll, Algebra Number Theory 17 (2023); Parent, Ann. Inst. Fourier 50 (2000, read on Numdam). Venues as the first review verified them from publisher records; no author matches the pull request's. The Alpöge–Anonymous–Claude repository carries no target, only comparisons.

## Not verifiable

- Rebolledo (Clay Math. Proc. 8): no legal copy was found; its locators were not checked. Each target it backs is also covered by a source that was read.
- Bosch–Lütkebohmert–Raynaud §9.3, Deligne–Rapoport VII, Merel 1994, Manin 1972, Mazur 1977 and 1978, Kamienny 1992 and Kato Corollary 14.3 were not read (paywalled). Milne's §3 was not reopened this round.
- The printed numbering of Parent 1999 given in the Conventions was not read in print; DKSS cites the paper as "Thm. 1.8 and Prop. 1.9", which agrees with it.
- The ranks over `𝔽₂` of the six `3 × 324` matrices of §5.4 were not recomputed.

## Source issues

- **Misprint** in Parent1999 at Proposition 1.3 (arXiv version, p. 2): the source says "one of the three cases" and then lists four; it should be "one of the four cases"; affects nothing.
- **Misprint** in Parent1999 at the remark after Proposition 1.3 (arXiv version, p. 2): the source bounds the nonsplit case by `2(1 + 3^d)`; it should be `2(1 + l^d)`, since `l = 5` when `p = 3`; affects nothing.

## For the human reviewers

- §§5.3 and 5.4 rest on finite rank computations whose data are in no cited source: 85 matrices of size `d × (p − 1)` over `𝔽₃` and six `3 × 324` matrices over `𝔽₂` with the choices of `H` and `t₀`. DKSS Lemma 5.6 covers the same pairs by another computation.
- The proof of §4.4 is the roadmap's own ("the proof of record"): Parent's Lemme 5.3 states the constants `8` and `8√2` and attributes them to an unpublished computation of Oesterlé.
