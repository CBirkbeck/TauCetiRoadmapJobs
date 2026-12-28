<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8165306602 -->
Review (claude) of 4b57fbf

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 12 of 13 source-locator blocks in Layers 1–3; contents compared with OAI26lib's folders and with OAI26TCD's sections: independent. KT03 was not read (settled as uncertified).

**Research link:** The README and OpenAI (2026), OAI26lib's `KatoTrihan.lean` and BSD assembly, connect the torus input to function-field Birch–Swinnerton-Dyer. OAI26TCD §§1.1, 13.2 names Kato–Trihan's conditional theorem (2003). Dwork (1962), §2, supplies the characteristic-series background for the finite-window determinant argument.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and fit. The field is arithmetic geometry, linked to function-field BSD. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was checked in OAI26TCD. Native finite-group, matrix and p-adic algebra supplies the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) `KT(f)` and the torus class are stated and owned here (3.10(b), (c)) and also by FunctionFieldLeadingTermsPartIV §§4.16(b) and 4.17(a), an open roadmap earlier in the merge order, and this README says the general statement is only planned by a roadmap that does not exist yet.

   An implementer who formalises 3.10(b), (c) and one who formalises Part IV's §§4.16, 4.17 would each define `KT(f)` and the torus class, and a reader of this README is told that the statement over a window of any base "is outside this roadmap: TransferToTheTorus plans" it (3.10, lines 962–966; Scope, lines 1196–1198; Conventions, lines 79–84), although an open roadmap states it.

   How I know. `TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md` at the head of roadmap pull request 9893 (`17cf8a3`) has `### 4.16 The leading value and the leading-term statement of a family` (line 854), whose clause (b) (line 865) defines `KT(f)` for a family over a window of any base: one finite primary part of `Ш(A_η)`, `A_η(K)` and `D_η(K)` finitely generated, every height `h` and every regulator `d > 0`, then `Ш(A_η)` finite and some `L` with `IsL(p, A, L)` with the lead `(rank A_η, d·#Ш·volume(N, ends)/(torOrd·torOrd))`. Its §4.17(a) (line 900) is "the torus class: for every prime `p` and every family `f` over the window of the line over `𝔽_p` …, `KT(f)`". Its Scope (lines 1400–1401) lists "the leading-term statement `KT(f)` of a family over a window, the torus class and the transfer class" among what it owns, and its Downstream consumers (lines 1372–1374) say that this roadmap "derives the torus class of 4.17 (a), with `KT(f)` of 4.16 (b), from twelve classes (its §3.10); 4.16 and 4.17 state `KT(f)`, the torus class and the transfer class for the whole family". This README's 3.10(b) (lines 952–958) is that statement at the window of the line, word for word in content (I compared the hypotheses, the quantifiers on `h` and `d`, and the value: on the constant elliptic curve both give the lead `(0, 1/p)` with `volume = #E(𝔽_p)²/p`, on the zero family both give `(0, 1)`), 3.10(c) (line 960) is Part IV's §4.17(a), and the Scope here (lines 1187–1189) says "This roadmap owns … the statement over the torus `KT(f)` and the torus class for the window of the line (3.10(b), (c))". A search of the roadmaps on main and at the open heads finds `KT(f)` in Part IV alone. The merge order lists FunctionFieldLeadingTermsPartIV before this roadmap, and none of Part IV's lines of needs cites this roadmap (its §4.17 says clause (a) "is not used by any statement of this roadmap"; its §5.14, which names §3.10 here, needs "nothing beyond the libraries"), so Part IV is the earlier owner. The earlier rounds could not see this: the design of Part IV on the board took these notions from TransferToTheTorus and had no §§4.16, 4.17.

   The smallest change. Keep 3.10 and its theorem, and make (b), (c) citations: in (b), "`KT(f)` is the leading-term statement of FunctionFieldLeadingTermsPartIV §4.16(b) for the family `f`; over the window of the line it reads: …" (the present text as the recall); in (c), "the torus class is FunctionFieldLeadingTermsPartIV §4.17(a)". Add `FunctionFieldLeadingTermsPartIV §§4.16 and 4.17` to the line of needs of 3.10 and to the Layer 3 Dependencies, with a `### From TauCetiRoadmap.FunctionFieldLeadingTermsPartIV` entry in the contracts. In the paragraph after (c), in the Scope bullet on TransferToTheTorus and in the Conventions bullet on the family's suppliers, say that the statement over a window of any base and the transfer class are FunctionFieldLeadingTermsPartIV §§4.16(b) and 4.17(b), and that TransferToTheTorus plans the proof of the transfer class; in Scope, move `KT(f)` and the torus class from what this roadmap owns to the Part IV bullet (this roadmap keeps the theorem: the torus class under twelve classes). I tested the citation on a copy of the README with `FunctionFieldLeadingTermsPartIV §§4.16 and 4.17` added to the line of needs of 3.10: the section check reads it at pull request 9893 (`17cf8a3`) and reports 0 findings, and the dependency check reports 168 roadmaps, 1162 edges (one more), 0 problems, with no UPWARD, CYCLE or `moved:` line. The filed text (board issue 45412, §10) cites `KT(f)` and the torus class from the first section of TransferToTheTorus, clauses (d) and (e); the board has placed that text in Part IV, so the citation follows it there and the row reads `cited: FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a)`. No statement, status or hypothesis of 3.10 or 3.12 changes.

**Summary.** The package needs one change. The finding of the previous round is repaired: 3.12 and the Summary now count the class of cells as a third hypothesis, as its owner states it. Since that round FunctionFieldLeadingTermsPartIV has been opened as a roadmap pull request, and it states the leading-term statement `KT(f)` and the torus class in sections of its own (its §§4.16(b) and 4.17(a)), "for the whole family"; this roadmap still states both in 3.10(b), (c), lists them among what it owns and says that the general forms are planned elsewhere, so the two objects have two owners. There is one finding (P2), three small corrections (two carried for the port, one new) and no format note; everything else withstood the review.

## C01 — The line of needs of 2.6 cites the whole of Layer RD.6 where 2.6(a) uses one section, §RD.6.100.

Carried from the two previous rounds, settled as not actionable in the package; the reason still holds and I do not reopen it. On main the last unit of that layer of PadicDifferentialEquationsAndRigidCohomology is §RD.6.99 and no text mentions RD.6.100, so the id resolves only once the unit is applied. For the port: write `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` on that line (lines 658–659) once the unit is in the supplier.

## C02 — The citations of AbelianDualityAndLiftingPartII on the lines of needs of 3.10 and 3.12 and in the Layer 3 Dependencies carry no sign.

Carried from the previous round, settled as not actionable in the package; the reason still holds: AbelianDualityAndLiftingPartII is not among the open roadmap pull requests and is still a package on the board (board pull request 48255, now at `265e022`), so a signed id is refused. I re-read its §§1.2(e), 3.5(e) and 3.9 at that head: (UV) "no class argument is used", (Mod) defined in §3.5(e), and §3.9 "(Mod) follows, for the Tau Ceti objects, with no named class". For the port, once that roadmap has a pull request in the roadmap repository: `AbelianDualityAndLiftingPartII §§1.2 and 3.5` (3.10), `AbelianDualityAndLiftingPartII §§1.2 and 3.9` (3.12), the same in the Dependencies, and delete the second sentence of the Conventions bullet "Citations on the lines of needs".

## C03 — Five sentences describe FunctionFieldLeadingTermsPartIV as a plan, and two of them no longer describe what it states at its head.

A reader who follows the Downstream consumers to Part IV finds something else there. Lines 1137–1142 say Part IV "plans to deduce the rank and leading-coefficient formula over every base from the torus class (3.10(c)), the transfer … and the factors at the ends" and that "3.12 lets it take the input with only" three hypotheses. At pull request 9893 (`17cf8a3`), Part IV's §4.10 deduces the one-primary class from the transfer class (its §4.17(b)) and five classes of other roadmaps, its §4.17 says the torus class "is not used by any statement of this roadmap", and it names §3.10 of this roadmap once, in the provenance of its §5.14; it does not cite 3.12. The status of 3.12 (lines 1093–1095) says the class of the sign "is planned to be proved by FunctionFieldLeadingTermsPartIV": its §3.9(b), (c) state it, given the resolution statement (R₀) over `𝔽_p` for every prime `p`. The Provenance (lines 1169 and 1173–1174) says Part IV "plans to show" the passage to the formula and that the relation to the Euler product "is planned" there: they are its §§4.10(e), (f) and 2.3(c). Would the author replace "plans" by the section in each place, say in the Downstream consumers that Part IV names 3.10 in the provenance of its assembly and deduces the formula from the transfer class, and say in 3.12 that the class of the sign is FunctionFieldLeadingTermsPartIV §3.9, given (R₀)? None of these sentences is a statement of a layer, and none sits on a line of needs.

## Questions for the author

- Now that FunctionFieldLeadingTermsPartIV is earlier in the merge order and states the class of the sign in its §3.9(c) given (R₀) over `𝔽_p`, would 3.12(c) be better stated with (R₀) in place of the class of the sign, citing that section? I did not check the route of that section, so this is a question and not a request.
- The Summary says Part IV "carries it to every base through TransferToTheTorus". Part IV takes the transfer class as a hypothesis (its §4.17(b)) and says TransferToTheTorus plans its proof; is "through the transfer class" what is meant?

## Verified sound

### Previous finding and its repair

| earlier remark | repaired passage | status |
|---|---|---|
| F01 (P2), the class of cells counted among the classes proved at their homes | Summary: "three hypotheses remain: the crystalline trace identity …, the class of cells (from which its owner derives the class of the twisted length test) and the class of the sign"; 3.12(b): "Given the crystalline trace identity …, the class of cells (FunctionFieldLeadingTerms §2.7(e)) and … FunctionFieldLeadingTerms §5.20(c), applied to the class of cells"; 3.12(c): "3.10 follows from (a), the class of the sign giving `a > 0`"; route: "which stays a hypothesis: FunctionFieldLeadingTerms states it as a class and gives a route to its instance … as a known theorem and not as one of its targets"; status: "none of the three is discharged here"; Scope: "the class of cells (§2.7)"; contract: "stated there as a class and taken as a hypothesis of 3.12(b), (c)" | repaired |
| C01, C02 | unchanged, for the port | carried (above) |

I read FunctionFieldLeadingTerms at pull request 9842 (`8ed44a0`, the head of the previous round): §2.7(e) "for all primes `p`, `ℓ` with `ℓ ≠ p`, cells for `(p, ℓ)` exist", with the Status "not a target of this roadmap: no section states that the cells of a cut are cells for `(p, ℓ)`"; §5.20(c) "The class of cells alone gives the class of the twisted length test"; §4.23(d) "the class of rationality on the torus (1.5(a)) holds with no hypothesis"; §1.5(b) "every fraction `L` over `ℚ` with `IsL(p, A, L)` and every lead `(r, a)` of `L`, `a > 0`". The repaired pattern (a hypothesis counted as proved at its home) was looked for in the other nine homes; their heads are those of the previous round (listed below), whose reading I rely on, except AbelianDualityAndLiftingPartII, which moved and which I re-read (C02), and CrystalsAndSyntomicWindowsPartV §2.2(e), re-read: "Given the six inputs, for every crystal theory …", as the Summary says. No maintainer notes were supplied.

### Principles

No route-specific shortcut, no re-planned roadmap other than R01, supply downward only, no copied passage, no algorithm, no admitted data, no `set_option`, no machine path and no pull-request number in the README, the Lean file, the manifest or the addition. `metadata.toml`: `topic = "math.NT"`, `core = true`.

### Source sample

The eleven sampled targets were set again beside the formal library at commit `25d68c0` (files of `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`; line numbers of each file's extraction). The author flagged no locator as unverified.

| target | declarations opened | result |
|---|---|---|
| 1.1 | `LeadingCoefficient/Probe.lean`: `Probes` (27–31), `Probes.length` (63–73), `length_reduction` (126–130) | fields primary, injective, range `ℓ^m x = 0`, kernel; `4*t < m`, `ℓ^t • a ∈ k.range`, `ev x = 0 → ℓ^t • x = 0`, `len ℓ M.ker ≤ t`; `len ℓ A < m`. Agree. |
| 1.2 | `LeadingCoefficient/Score.lean`: `Profile` (23–27), `net` (29), `runCx` (31); the levels `0 < k ≤ m²` of `Score` as `WinScore.lean` (87–92) unfolds it | finite `Hⁱ`, `H⁰ = H⁴ = 0`, the Euler relation, net `len H¹ − len H³`, run complex at `ℓ^k`. Agree with 1.2(a). `ScoreFiber.lean` (`run_shift`, `tame_score`) was not reopened this round; the previous round's reading of 1.2(b), (c) stands. |
| 1.3 | `Layer.lean`: `stabilize` (30–40); `Bases.lean`: `deep_basis` (175–183) | `c + t < m`, the two-case trigger, three conclusions; `≤ c·r` and the valuation identity. Agree. |
| 2.4 | `DworkTrace/Poly.lean`: `integrate` (96–100); `Weighted.lean`: `char_bound` (34–37), `weighted_inv` (55–61) | precision `3d − j`, conclusion `C + d`; `w j ≤ 0`, `+ 1`; `0 ≤ r`, cap, `det ≠ 0`, `≤ Σw − r + n`. Agree. |
| 2.5 | `Window.lean`: `Dagger` (30–31), `fro` (33–34), `floorCost` (81–82), `weight` (110), `hor_cost` (127–134) | `c*n < |k|`; `card (I × win (4b))·(−4)`; `c < b`, `Prec (−1) u`, bound `floorCost I b − 1 − M/b + n`, both conclusions. Agree. |
| 2.6 | `Affine.lean`: `trace_formula` (161–172); `Teich.lean`: `Rate` (100), `TeichMoment` (151–154), `match_teich` (156–158); `Compare.lean`: `Match` (24–26), `cross` (59–64) | `c < M`, `1 < q`, `0 < d`, power sums for `k : ℤ`, `List.range d`; `c*n < M`; loss `n/3`. Agree. |
| 2.7 | `Square.lean`: `profile_square` (141–152); `WinScore.lean`: `Horizon` (81–85), `win_score` (87–89) | costs `k/2`; `B` at `M/2` with weights `1`, costs `m²/2`; `0 < m`. Agree. |
| 2.8 | `Horizon.lean`: `horizon` (120–125); `Determinants.lean`: `dwork` (42–49) | `∀ᶠ m, ∀ M ≤ H·m²`, both matchings; `∀ᶠ H, ∀ᶠ m, ∀ F`, weights `(p, 1)`, `(2(Hm²) − 1)·g`. Agree. |
| 3.9 | `Level.lean`: `level` (170–198); `ReadScore.lean`: `Readout` (82–87); `BirchSwinnertonDyer.lean`: `conclude` (61–69) | every hypothesis of (a) with `c ≤ t`, `12*t < m`; the six premises of the readout; the product formula. Agree. |
| 3.10 | `KatoTrihan.lean`: the instance (89–133) | twelve class arguments counted (`Crystal.Theory`, `ModelExists`, `UVExists`, `TailPackage`, `CrystalTrace`, `Syn.Comparison`, `Sel.Arithmetic`, `Depth.Package`, `TwistTheory`, `ShaOpen`, `GmSign`, `GmRational`); sign used at line 100; `conclude` applied with `ShaOpen.torsion`. Agree. |
| 3.12 | the same instance, `val_abs` at line 119; the homes at their heads | (a) is the instance without line 100; (b), (c) as repaired |

### Adversarial computations

Rows of this round; for the text no repair touched I rely on the previous round's table, whose rows carry computed values, and recomputed the instances below independently.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.12(b), hypotheses left | the 12 classes minus the sign and the trace identity | 10 left; 9 are theorems with no hypothesis at their homes, the twisted length test is §5.20(c) from the class of cells | (b) has 2 hypotheses, (c) 3; the Summary's "three" agrees | none |
| 3.12(c), "3.10 follows from (a)" | (a): 11 classes give `|a|`; the sign class as FunctionFieldLeadingTerms §1.5(b) states it (every `L`, every lead) | constant curve: `|a| = 1·1·(#E²/p)/#E² = 1/p`; the sign excludes `−1/p`; `a = 1/p` | holds; "from (c)" would fail, the class of cells not being among the twelve | none |
| 3.10 Check, constant curve | `L = (1 − (a/p)X + X²/p, 1 − aX + pX²)` at `1` | `((p + 1 − a)/p)/(p + 1 − a) = 1/p`; `gh_n = (αⁿ + βⁿ)(1 − p^(−n))`, the sum over `pⁿ − 1` points of the trace `(αⁿ + βⁿ)/pⁿ` | agrees with `vol = #E²/p` | none |
| 3.10(b) against FunctionFieldLeadingTermsPartIV §4.16(b) | constant curve; zero family | both: lead `(0, 1/p)` with `volume = p·(N₀/p)²`; both `(0, 1)` with `volume = 1` | the same statement at the window of the line | R01 |
| 2.6(a), headline | `q = 2`, `d = 1`, `V = T + T⁻¹`, `M = 2`, family `(1)`; the same at `M = 1 = c` | window `{−1, 0, 1}`, diagonal entries `[−a = ±1]`: `tr A = 2`; left side `V(1) = 2 = 1·2`. At `M = 1`: `tr A = 0 ≠ 2` | holds; `c < M` needed | none |
| 2.6(a) | `q = 3`, `d = 1`, `V = T²`, `M = 3`, family `(1, −1)` | `a − 3a = 2` at `a = −1`: `tr A = 1`; `Σ t² = 2 = (3 − 1)·1`; power sums `2` or `0` by parity | holds | none |
| 3.9(e), headline | `X = ℤ/3`, `Y = ℤ/2`, `S = ℤ/5`, `d = 2`, `ν = 3`, `r = R = 0` | `a = 2·5·3/6 = 5`; at `2`: `u = 0 − 0 + 1 = 1 = 0 − 0 + 1`; at `3`: `−1 = 0 − 1 + 0`; at `5`: `1 = 1 − 0 + 0` | holds | none |
| 2.8(b), weight | `H = 1`, `m = 2`, `g = 1` | `(2·4 − 1)·1 = 7 = #{a : |a| < 4}` | holds | none |
| 1.1(b) | `m = 9`, `t = 2`, `G = ℤ/ℓ¹¹`, `A = G[ℓ⁹]`, `β = ℓ²·` on `ℤ/ℓ⁹` | `ker β = ℓ⁷A = A ∩ ℓ⁹G`; `len ker M = 2 ≤ t`; `11 = 9 + 2`; `8 < 9` | holds | none |
| 2.4(c) | `R = (1 − p⁷X, 1)`, `d = 2` | `gh_j = −p^(7j)`, `7j ≥ 6 − j`; value `−p⁷`, precision `7 ≥ 0 + 2` | holds | none |
| Addition §RD.6.100, sharpness | `n = 1`, `q = 2`, `d = 1`, `U = T`, `M = 1` | `c = 1 = (q − 1)M`; `θ(1) = ψ(T) = 0`, left `0`; family `(1)`, right `tr U(1) = 1` | strict inequality needed, as its Check says | none |
| Addition, window bound | step 4 | `|a_r| ≤ c(1 + q + ⋯ + q^(d−1))/(q^d − 1) = c/(q − 1) < M` | uses `c < (q − 1)M` exactly | none |

### Library, duplication and overlap

Opened at the pins: `LaurentPolynomial.eval₂` and its lemmas (Mathlib/Algebra/Polynomial/Laurent.lean, 538–573), `AddCommGroup.torsion`, `AddCommGroup.primaryComponent` (Mathlib/GroupTheory/Torsion.lean, by `to_additive` from the definitions at 371 and 450), `Matrix.charpolyRev` (Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean), `HomotopyCategory.mappingConeCompTriangleh_distinguished` (Mathlib/Algebra/Homology/HomotopyCategory/Triangulated.lean), `AddSubgroup.index_range_nsmul` (Mathlib/GroupTheory/IndexNSmul.lean), `FiniteField.sum_pow_units` (Mathlib/FieldTheory/Finite/Basic.lean), `Padic.valuation_ratCast` (Mathlib/NumberTheory/Padics/PadicNumbers.lean), `Polynomial.gaussNorm_mul` (Mathlib/RingTheory/Polynomial/GaussNorm.lean); `Matrix.eval_charpolyRev_eq_det_one_sub_smul` (TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean), `TauCeti.Dagger.weakCompletion` (TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean, a subalgebra with no Laurent coefficients or evaluation), `CochainComplex.mappingCocone.relativeCoordinates`, `mapOfHomotopy`, `acyclic_mappingCocone_id` (TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone). None states either Lean headline. The four names the README gives as its own are declared in `Suggested.lean`. A search of main and the open heads for probe pairs, twisted Lang rows, window scores and a trace formula on windows of Laurent polynomials finds no other owner; `KT(f)` is found in FunctionFieldLeadingTermsPartIV (R01).

The addition: `additions.json` names Layer RD.6 of PadicDifferentialEquationsAndRigidCohomology and the id RD.6.100; on main the layer's last unit is §RD.6.99 and RD.6.100 is mentioned nowhere; no open pull request or board package adds that id. The unit is unchanged since the previous round, which reviewed it as a statement; I recomputed its sharpness Check and the window bound (table).

Overlap check: read FunctionFieldLeadingTerms (pull request 9842), CrystalsAndSyntomicWindowsPartVI (9837), FunctionFieldLeadingTermsPartII (9869), FunctionFieldLeadingTermsPartIV (9893), CrystalsAndSyntomicWindowsPartV (9838); the other two lists are empty. Shared objects and owners: fractions, leads, L-fractions, families, inversion cost, the classes of rationality, sign, cells and the twisted length test — FunctionFieldLeadingTerms; frames, squares, slots, the window comparison — CrystalsAndSyntomicWindowsPartVI; the arithmetic and depth packages — FunctionFieldLeadingTermsPartII; the crystalline trace identity — CrystalsAndSyntomicWindowsPartV; `KT(f)` and the torus class — stated by both this roadmap and FunctionFieldLeadingTermsPartIV, owner FunctionFieldLeadingTermsPartIV (R01). No open pull request changes this roadmap or drops an id it cites.

### Supplier citations of the changed sections

Heads read: FunctionFieldLeadingTerms 9842 `8ed44a0`; FunctionFieldLeadingTermsPartII 9869 `ccd0601`; FunctionFieldLeadingTermsPartIV 9893 `17cf8a3`; CrystalsAndSyntomicWindows 9840 `aac8f86`, PartIII 9802 `a0af173`, PartIV 9807 `50f0c0d`, PartV 9838 `513efd4`, PartVI 9837 `bf1adea`, PartVII 9849 `01b9836`; NeronModelsAndHeights 9780 `5ba7b08`; NeronModelsAndHeightsPartII 9835 `37595dd`; AbelianDualityOnTori 9832 `149600b`; DivisorClassesOnSurfacesOverFiniteFieldsPartIII 8864 `f01f9a3`; AbelianDualityAndLiftingPartII board pull request 48255 `265e022`; PadicDifferentialEquationsAndRigidCohomology on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (§RD.6.100, the section this package adds) | yes: the unit `packages/FunctionFieldLeadingTermsPartIII/additions/dwork-trace-laurent-windows.md`; main's Layer RD.6 ends at RD.6.99 and names no RD.6.100, so the id is the next free one | yes | route (a) uses clause (b) of the unit at `n = 1`, over any commutative ring, with `c < M ≤ (q − 1)·M`; the unit's own needs line cites §RD.6.6 *Dwork operators*, which main has. The counterparts §§RD.6.23 and RD.6.26 named in prose (rigid Lefschetz trace formula, Monsky–Washnitzer fixed point formula) exist on main under those titles |
| 3.12 | FunctionFieldLeadingTerms §1.3 | yes | yes | (a): leads, with a nonzero value |
| 3.12 | FunctionFieldLeadingTerms §2.7 | yes | yes | (e): the class of cells, a class; here a hypothesis |
| 3.12 | FunctionFieldLeadingTerms §4.23 | yes | yes | (d): rationality on the torus with no hypothesis |
| 3.12 | FunctionFieldLeadingTerms §5.20 | yes | yes | (c): the class of cells alone gives the class of the twisted length test |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | (b) of each: "The class of the arithmetic package holds"; "The depth package holds … with no hypothesis" |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1; PartIV §3.4; PartVI §3.7; PartVII §3.7 | yes | yes | heads unchanged since the previous round, whose reading stands |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | (e): "Given the six inputs, for every crystal theory …" |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a): `Ш` torsion; head unchanged |
| 3.12 | AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.9 | yes, board | yes | re-read at the new head; C02 |
| 3.12 | §3.10 (own) | yes | yes | steps (1)–(7) |

The dependency check returned:

```text
depcheck: 168 roadmaps, 1161 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (pull request 9837 at bf1adea); FunctionFieldLeadingTerms (9842 at 8ed44a0); NeronModelsAndHeightsPartII (9835 at 37595dd); CrystalsAndSyntomicWindows (9840 at aac8f86); AbelianDualityOnTori (9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (9838 at 513efd4); NeronModelsAndHeights (9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (9849 at 01b9836); FunctionFieldLeadingTermsPartII (9869 at ccd0601); CrystalsAndSyntomicWindowsPartIII (9802 at a0af173)
sections: 0 finding(s) against bc9cdcb8b6cc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. Every section has a line of needs; the line of 3.12 no longer lists FunctionFieldLeadingTerms §2.25, which only its route's prose names as the place of a route not taken.

### Lean acceptance test, headlines and downstream use

`lake env lean` on `Suggested.lean` from the pinned checkout: two warnings, `declaration uses 'sorry'` at 59:8 and 90:8, nothing else. The elaborated types of the four declarations keep every binder and agree with README 2.6(a), 3.9(b) and 3.9(e). One-tactic probe on a copy, both admitted theorems with `first | rfl | simp | infer_instance | decide`: both fail (the trace goal is left unsolved; `decide` refuses the readout conclusion, the others do not apply). No padding.

| headline (Summary) | treatment | assessment |
|---|---|---|
| Readouts at every prime, 3.9(e) | `readouts_at_every_prime`, with `Readout` | stated on native carriers |
| Dwork's trace formula on windows, 2.6(a) | `dwork_trace_formula_window`, with `windowMatrix` | stated on `LaurentPolynomial` over commutative rings |
| Determinant theorem at `p`, 2.8(b) | module docstring: not statable | frames, scores, the window comparison, Laurent coefficients and Teichmüller evaluation on the weak completion are in neither pinned library; the reason holds |
| Input over the torus, 3.10 and 3.12 | module docstring: not statable | families, Néron models, `Ш`, heights, volumes and the classes are in neither pinned library; the reason holds |

Downstream use: readouts at every prime, 7 clauses: `X`, `Y` finitely generated → Mathlib `AddGroup.FG`; `S` torsion → `IsAddTorsion`; one finite primary part → `AddCommGroup.primaryComponent`; positive `a`, `d`, `ν` → 3.9(e); the level readout → 3.9(b), `Readout`; eventually in `m` → `Filter.atTop`; conclusion → `readouts_at_every_prime`.

Downstream use: Dwork's trace formula on windows, 6 clauses: ring map and Laurent matrix → Mathlib `LaurentPolynomial`, `eval₂`; window matrix → `windowMatrix`; `c < M` → 2.6(a); units with the power sums → 2.6(a), instance 2.6(b); ordered product → 2.6(a); identity → `dwork_trace_formula_window`, from the addition §RD.6.100.

Downstream use: the input over the torus, 11 clauses: family → FunctionFieldLeadingTerms §1.27; L-fraction and lead → its §§1.26, 1.3; `Ш` torsion → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2, 2.3; height and regulator → NeronModelsAndHeightsPartII §3.3; volume → NeronModelsAndHeights §3.4; score at `p` → 2.8(b); scores at `ℓ ≠ p` → 1.2(c) with FunctionFieldLeadingTerms §§5.16, 5.20(a); readout data → FunctionFieldLeadingTermsPartII §§3.9, 4.13 and 3.9(c); conclusion → 3.9(e); the reduced hypotheses of 3.12 → nine homes, the class of cells a stated hypothesis (FunctionFieldLeadingTerms §2.7(e)); the statement `KT(f)` and the torus class themselves → 3.10(b), (c) here and FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a): two providers (R01).

### Filed text, independence, scope

The filed text (board issue 45412) was set beside the package again for §10 and the sampled statements; the other sections are unchanged since the previous round's comparison (§§1–9 are 1.1–3.9, reworded; §10 is 3.10, `corrected: F01`, `corrected: F02` of the second round, carried as corrected; §11 is the Provenance section). This round's repair touched only 3.12, which is beyond the filed text. R01's repair makes the filed citation of `KT(f)` and the torus class follow the text to FunctionFieldLeadingTermsPartIV.

Filed text: 11 sections compared; departures: none.

Wording: the eleven sampled targets and five further passages (the two theorem docstrings of `Suggested.lean`, the Counterparts paragraph of 2.5, the two Provenance paragraphs) were put beside their sources; the formal library is Lean code with one-line comments and no sentence of the roadmap follows a source sentence. Arrangement: Layers 1 and 3 both draw on the library's `LeadingCoefficient` folder and Layer 2 on `DworkTrace`; the order is forced by the lines of needs (1.2 needs 1.1; 2.5 needs 2.4; 2.6 needs 2.5; 2.7 needs 1.2 and 2.5; 2.8 needs 2.4–2.7; 3.9 needs Layer 1; 3.10 needs 2.8 and 3.9). No table, figure or data is taken over.

Source independence: 16 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), none shared; largest share OAI26lib, 12 of 13 source-locator blocks in Layers 1–3; contents compared with OAI26lib's folders and with OAI26TCD's sections: independent. KT03 was not read (settled as uncertified).

Research link: The README and OpenAI (2026), OAI26lib's `KatoTrihan.lean` and BSD assembly, connect the torus input to function-field Birch–Swinnerton-Dyer. OAI26TCD §§1.1, 13.2 names Kato–Trihan's conditional theorem (2003). Dwork (1962), §2, supplies the characteristic-series background for the finite-window determinant argument.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and fit. The field is arithmetic geometry, linked to function-field BSD. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was checked in OAI26TCD. Native finite-group, matrix and p-adic algebra supplies the lowest layer.

The sources' author is OpenAI; no cited manuscript or repository is the pull request author's own.

## Not verifiable

- KT03 was not read: the manifest settles it as uncertified, and the README names it only as OAI26TCD prints it.
- The formal library was read as text at the commit the manifest gives; it was not built.
- The routes of FunctionFieldLeadingTermsPartIV §§3.9 and 4.10 were read as statements only (C03 and the first question rest on what they state, not on their proofs).
- How the roadmap repository's section reader will take the unsigned AbelianDualityAndLiftingPartII ids once that roadmap is in the tree was not run (C02).

Automatic checks set aside as false positives: the report that AbelianDualityAndLiftingPartII exists nowhere (it is a board package, read at its head); the report that §RD.6.100 does not exist (it is the unit this package adds).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` lines 59–67 and 76–82 follow OAI26lib's `DworkTrace/Affine.lean` `trace_formula` and `LeadingCoefficient/ReadScore.lean` `Readout` in statement shape, with other names (repository github.com/openai/math, commit `25d68c0`, Apache-2.0 per the manifest).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4b57fbf1d14bac8acb7a172413770a8050812da4", "job": "REV-PKG-FunctionFieldLeadingTermsPartIII~5", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
