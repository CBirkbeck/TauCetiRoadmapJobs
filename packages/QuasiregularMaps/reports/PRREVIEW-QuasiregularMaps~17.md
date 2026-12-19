# Review of QuasiregularMaps (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `7bd4391`. The change drops the supplier-gap tokens from sixteen *Needs* lines and relabels the six gap paragraphs of the SobolevMapsBetweenManifolds contract as statements of what is used. I checked each SobolevMapsBetweenManifolds section those lines cite (on `main`), and DifferentialGeometry 12.1, against what the citing section uses, and each relabelled paragraph against the sections it names. All of them hold, so the previous review's C02 is repaired, though not in the way it proposed. Accepted, with seven small corrections and one format note, none blocking: three in the changed text, one on the order with the other open pull request that changes these lines, and three in untouched text. Nothing is left for a human to decide.

## C01 — The relabelled Jacobian paragraph says `J(A) = det A` "for endomorphisms" without saying that one orientation is used on both sides

The paragraph now states what is taken from SobolevMapsBetweenManifolds §6.1. Its clause "and `J(A) = det A` for endomorphisms" (README line 1927) drops the hypothesis that §6.1 states: "when `V = W` with one orientation". With two different orientations the value is `−det A`. For example, the identity `(ℝ², std) → (ℝ², −std)` has `J = −1` and `det = 1`, which the Conventions (line 154) and the Check of §2.9 use. Tau Ceti's `Orientation.orientedJacobian_eq_neg_det_of_ne` (`TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`) proves exactly this. "For an endomorphism with one orientation on both sides", as the Conventions put it at line 132, would make the clause say what §6.1 supplies.

## C02 — Layer 1 takes the linear oriented Jacobian from SobolevMapsBetweenManifolds §6.1, but the pinned Tau Ceti already has it

The rewritten *Needs* lines of §1.2, §1.3 and §1.5 (lines 247, 276–277, 325) name SobolevMapsBetweenManifolds §6.1 as the only provider of `J(A)`. At the pin, `TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean` has `Orientation.orientedJacobian`, defined by the volume-form identity, together with `orientedJacobian_comp`, `orientedJacobian_neg_left`, `orientedJacobian_neg_right`, `abs_orientedJacobian` (equal to `normDet`), `abs_orientedJacobian_le` and `orientedJacobian_self`. That is every property Layer 1 uses. SobolevMapsBetweenManifolds' `Suggested.lean` restates them under its own namespace. If these lines also named the Tau Ceti declarations, Layer 1 would rest on Mathlib and Tau Ceti alone. The "In Lean" line of the same contract paragraph (lines 1923–1925) could name them too, for the linear part. SobolevMapsBetweenManifolds §6.2–§6.3 stay the providers of `J_f` for Layer 2.

## C03 — The removed gap token for the weak differential also stood for SobolevMapsBetweenManifolds §3.1, and no changed *Needs* line names §3.1 instead

According to the contract paragraph (lines 1910–1911), the token `sobolev-maps-weak-differential` covered §4.3 and §3.1, the agreement of chartwise null sets with the null sets of `TauCeti.riemannianVolume`. The rewritten lines keep §4.3 only. Four sections use that agreement directly:

- §2.1, in its third bullet ("almost every" does not depend on the metric);
- §2.6, whose route reads the zero weak gradient in a chart;
- §2.7, whose route turns an almost-everywhere bound into one off a chartwise null set;
- §2.8, where Rademacher's theorem in charts gives differentiability almost everywhere for the volume.

The Conventions (lines 108–113) justify this step by §3.1. No schedule changes, since SobolevMapsBetweenManifolds §4.3 needs §3.1 and Layer 2's Dependencies list it. Adding §3.1 to those four lines would make each one complete.

## C04 — Another open pull request rewrites the same lines differently, and the description gives no order

The open pull request #5316 ("Close 8 declared supplier gaps of the analysis roadmaps") changes the same lines of `TauCetiRoadmap/QuasiregularMaps/README.md`, so the two heads conflict. At its head, #5316 rewrites the same six paragraphs as "What this roadmap uses", with a locator on each clause. It adds §3.1 to five *Needs* lines and §6.2 to that of §2.9. It lacks `main`'s PlanarQuasiconformalMaps bullets in Downstream consumers and in Scope and ownership (lines 1604–1609 and 1705–1710 here). So #5316 is the one to rebase onto `main` after this merges, or to drop its QuasiregularMaps part. A sentence in the description saying which would settle it.

## C05 — Untouched text: `Suggested.lean` restates with `sorry` four theorems that the pinned Tau Ceti proves

This is the previous review's C03, still open. `ae_hasLineDerivAt_of_hasWeakFDerivOn` (line 181) and `isACLpOn_iff_exists_hasWeakFDerivOn` (line 164) are `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` and `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` (`TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean`). `IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` (line 94) and `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` (line 110) are the `TauCeti.IsQuasiregularOn` theorems of those names (`TauCeti/Analysis/Quasiregular/InnerOuter.lean`). As acceptance tests, these four ask an implementer for nothing. A separate pull request could name them in the module docstring as proved, and keep `isQuasiregularOn_iff_isACLpOn` (line 195), stated on Tau Ceti's carriers.

## C06 — Untouched text: the items that the pinned Tau Ceti realises carry no `*In Tau Ceti:*` line

This is the previous review's C04, still open. At the pin:

- §1.1 is `LinearMap.minimalStretch` (`…/SingularValues/Least.lean`);
- §1.2 is `Orientation.outerDistortion` and `Orientation.innerDistortion` (`TauCeti/Analysis/InnerProductSpace/LinearDistortion.lean`);
- §1.5 has `Orientation.orientedJacobian_wirtingerPartsCLM`;
- §2.9 is `TauCeti.IsQuasiregularOn` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`);
- §5.1 is `TauCeti.IsACLOn` and `TauCeti.IsACLpOn` (`TauCeti/Analysis/Calculus/ACL/Basic.lean`);
- the Euclidean form of §3.2, and §5.2, are the theorems of C05.

Each item would keep its statement and gain such a line.

## C07 — Untouched text: the route of §4.1 cites Heikkilä–Pankka §1, p. 1 for the norm comparison, which that page does not contain

In the route (line 821), the parenthesis after "the norm comparison of SobolevMapsBetweenManifolds §5.3" cites HeikkilaPankka2025 §1, p. 1. That page gives the definition with (1.1) for oriented Riemannian manifolds and says nothing about changing the metric. The comparison is SobolevMapsBetweenManifolds §5.3, with Rickman1993 Ch. I. Moving the Heikkilä–Pankka locator to the definition, or dropping it, would avoid sending a reader to the wrong page.

## N01 — The six "Used from these sections:" lines (1908, 1914, 1920, 1927, 1934, 1939) are single unwrapped lines of 300–500 characters, each with a capital letter after the colon

Wrapping them like the surrounding text would help. Attaching each clause to the section that supplies it, as the paragraph above each one already lists them, would help more.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Used: the class (SMBM §§4.2, 4.4, 4.5) | identity of `M`; `x/|x|` on `ℝⁿ∖{0}`; `ℝ` with `U_k = (k−1, k+1)` | identity in class for all `p`; `x/|x|` in class on `ℝⁿ∖{0}`, no continuous extension so not on `ℝⁿ`; cover glues (§4.5) | Pass | None |
| Used: weak differential, null sets (§§4.3, 3.1) | `f(t) = |t|`; metrics `dx²`, `e^{2x}dx²` on `ℝ` | `Df = sign t` a.e., value at `0` free; densities `1`, `eˣ`: same null sets (§3.1 statement) | Pass | C03 (where it is used) |
| Used: the norm (§§5.1–5.3) | `f(t) = |t|^{1/2}`; `g = dx²`, `g' = 4dx²` | `‖Df‖ = 1/(2|t|^{1/2}) ∈ L^p_loc` iff `p < 2` = membership iff `p < 2`; `‖Df‖' = 1/2`, factor `2` | Pass | None |
| Used: the Jacobian (§§6.1–6.3) | `diag(2,1)`; identity `(ℝ²,std)→(ℝ²,−std)`; `|x|^{−1/2}x` on `ℝ²` | `J = normDet = 2 ≤ 4 = ‖A‖²`; `J = −1 ≠ 1 = det`; `|J_f| = |x|^{−1}/2 ≤ |x|^{−1} = ‖Df‖²`, `L¹_loc` | Pass except clause | C01 |
| Used: chain rules (§§4.6, 3.3) | covering `ℝ → S¹`; `g(y) = y²`, `f = |t|^{1/2}` | preimage of a point `ℤ`, null; `dg∘Df = 2|t|^{1/2}·sign t/(2|t|^{1/2}) = sign t = D|t|` | Pass | None |
| Used: Euclidean case (§§1.2, 7.1) | fold; same with `o`, `−o` | `Du = diag(sign x₁,1,…)`, `‖Du‖ = 1`, `J_f = det Du = sign x₁`; with `−o`: `J_f = −det Du` | Pass | None |
| §1.2 (*Needs* changed) | `diag(2,1)`; `R = diag(−1,1)` | `q_O = 4/2 = 2`, `q_I = 2/1 = 2`; `q_O(R) = ∞`, `q_I(R) = 0`; Tau Ceti `orientedJacobian_self` gives `det` | Pass | C02 |
| §1.3 (sampled) | `diag(3,2,1)`; MRV (2.25) | `q_O = 27/6 = 9/2`, `q_I = 6`; `6 ≤ 81/4`, `9/2 ≤ 36`; (2.25) on printed p. 15 | Pass | None |
| §2.1 (*Needs* changed) | `(M,o)→(M,−o)`; `max(0,t)`, `n = 1` | `1 ≤ K·(−1)` false for `K ≥ 1`; `1 ≤ 1·1` on `t > 0`, `0 ≤ 0` on `t < 0`: 1-quasiregular | Pass | C03 |
| §2.2 (sampled) | `z ↦ z²`; MRV 2.20 | `q_O = (2|z|)²/(4|z|²) = 1`, `K_O = 1`; source sets `K_O = ∞` off quasiregular maps, printed p. 14 | Pass | None |
| §2.3 (sampled) | `M = ∅`; MRV 2.20 | ess sup `0`, `K_O = max(1,0) = 1`, set `[1,∞)`; source: smallest `K ≥ 1`, p. 14 | Pass | None |
| §2.4 (sampled) | radial `a = 1/2`, `n = 3` | `J = |x|^{−3/2}/2`, exponent `−3/2 > −3`: `L¹_loc`; SMBM §6.3 gives `L¹_loc` at `p = n` | Pass | None |
| §2.5 (sampled) | shear `(x, y + x³/3)`, `R = 1` | `‖Df‖ = (1+√5)/2 ≈ 1.618`, `K_O ≈ 2.618`; on `ℝ²`, `‖Df‖ ~ x² → ∞`; SMBM §4.5, DG 12.1 | Pass | None |
| §2.7 (sampled) | `x ↦ −x`, `n = 2, 3` | `J = +1`, `q_O = 1`; `J = −1`, `q_O = ∞`; SMBM §4.4 `Df = mfderiv`, §6.2 `J_f = J(mfderiv f)` | Pass | C03 |
| §2.8 (sampled) | winding map; HP Lemma B.2 | singular values `2,1,1`: `q_O = 8/2 = 4`, `q_I = 2`; B.2: `W^{1,∞}` by Stokes, closed `M`, pp. 23–24 | Pass | None |
| §2.9 (*Needs* changed) | fold | `‖Du‖ⁿ = 1 ≤ K·(−1)` false for all `K`; SMBM §7.1 gives `J_f = det Du`, one orientation | Pass | None |
| §4.1 (sampled) | `T²`, `g' = dx² + 4dy²` | `‖dπ‖' = 2`, `ρ_N = 2`, `J' = 2`, `q'_O = 2 ≤ (2/1)² = 4`; HP p. 1: definition only | Pass | C07 |
| §4.2 (*Needs* changed) | reflection `(ℝⁿ,std)→(ℝⁿ,−std)` | `J = −det R = 1`, `‖R‖ⁿ = 1`: 1-quasiregular; SMBM §6.2 sign law | Pass | None |
| §4.3 (*Needs* changed) | `θ = R`, standard orientations | `J(id∘R) = −1`: not quasiregular; SMBM §4.6(a) for submersions, local diffeomorphisms as a special case; §3.3 | Pass | None |
| §4.4 (*Needs* changed) | radial `a = 2` after `a = 1/2` in `ℝ³` | composite = identity, `K_O = 1 ≤ 4·2 = 8` | Pass | None |
| Headline §3.2, Euclidean (Lean 94, 110) | radial `a = 1/2` in `ℝ³` | `det Du = |x|^{−3/2}/2 = 2²·|x|^{−3/2}/8`: equality; with `K` for `K²`: `1/2 ≤ 1/4` false | Pass | C05 |
| Headline §5.2 (Lean 164, 181) | `|x|^{1/2}` on `(−1,1)` | derivative `|x|^{−1/2}/2 ∈ L^p_loc` iff `p < 2`, on both sides | Pass | C05 |
| Headline §5.3 (Lean 195) | identity; reflection `x₁ ↦ −x₁` | `1 ≤ K·1` on both sides; `det = −1`: `1 ≤ −K` false on both sides | Pass | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `J(A)`, sign under reversal; also at the Tau Ceti pin (C02) |
| §1.3 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `|J(A)| = normDet A` |
| §1.5 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `J(A) = det A`, one orientation |
| §2.1 | SobolevMapsBetweenManifolds §4.2 | yes | yes | continuous class |
| §2.1 | SobolevMapsBetweenManifolds §4.3 | yes | yes | `Df`, a.e. unique |
| §2.1 | SobolevMapsBetweenManifolds §5.1 | yes | yes | `‖Df‖`, Riemannian specialisation |
| §2.1 | SobolevMapsBetweenManifolds §§6.1–6.3 | yes | yes | `J_f`, Hadamard `J_f ≤ ‖Df‖ⁿ` |
| §2.2 | SobolevMapsBetweenManifolds §§4.2, 4.3, 5.1, 6.2 | yes | yes | measurability for `essSup` via chart-measurability |
| §2.3 | SobolevMapsBetweenManifolds §§4.3, 6.2 | yes | yes | — |
| §2.4 | SobolevMapsBetweenManifolds §§6.2–6.3 | yes | yes | Hadamard, `L¹_loc` at `p = n` |
| §2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction, locality, glued differential |
| §2.5 | DifferentialGeometry 12.1 | yes (bold label 12.1) | yes | `Bundle.ContMDiffRiemannianMetric.restrictOpenTangentSpace`, any `n`, so `C⁰` too |
| §2.6 | SobolevMapsBetweenManifolds §§4.2–4.3 | yes | yes | `W^{1,1}_loc`, `Df` |
| §2.7 | SobolevMapsBetweenManifolds §§4.4, 5.1, 6.2 | yes | yes | `Df = mfderiv f`; `J_f = J(mfderiv f)` |
| §2.8 | SobolevMapsBetweenManifolds §§1.2, 4.2, 4.3 | yes | yes | chart definition, chart formula |
| §2.9 | SobolevMapsBetweenManifolds §7.1 | yes | yes | class, `Df = Du`, `J_f = det Du` |
| §4.1 | SobolevMapsBetweenManifolds §§4.5, 5.3, 6.2 | yes | yes | metric copies; norm comparison; `J'_f = (ρ_N/ρ_M) J_f` |
| §4.2 | SobolevMapsBetweenManifolds §6.2 | yes | yes | sign law |
| §4.3 | SobolevMapsBetweenManifolds §§3.3, 4.6(a), 6.1 | yes | yes | submersion statement specialises; multiplicativity |
| §4.4 | SobolevMapsBetweenManifolds §§4.6(b), 6.1 | yes | yes | no bound on `dg` |

- Previous review: no findings. Its C01 was repaired on `main` before this pull request (Downstream consumers, lines 1604–1606). Its C02 is repaired here, differently: the paragraphs are kept as statements of what is used, and each was verified true against the supplier. Its C03 and C04 are not repaired and lie in untouched text (C05, C06 here).
- Source locators checked against the text: 10. MartioRickmanVaisala1969: 2.1, p. 7; 2.20, p. 14; (2.24)–(2.25), p. 15, with printed pages read from the running heads. HeikkilaPankka2025: §1, p. 1 with (1.1); Appendix B, p. 23; Proposition B.1, p. 23, proof p. 24; Lemma B.2, pp. 23–24.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 16. These are `Orientation.orientedJacobian` and its seven lemmas named above; `Orientation.outerDistortion` and `innerDistortion`; `LinearMap.minimalStretch`; `TauCeti.IsQuasiregularOn`, `IsACLOn`, `IsACLpOn`; the four theorems of C05; and `Bundle.ContMDiffRiemannianMetric.restrictOpenTangentSpace`.
- Cross-roadmap citations resolved: 20 rows above, against SobolevMapsBetweenManifolds and DifferentialGeometry as they stand on `main` (this pull request does not change either). No QuasiregularMaps id that other roadmaps cite (PlanarQuasiconformalMaps §§2.4, 2.7, 2.9, 2.10, 5.1, 5.2) changes.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: the worker's run passed every check. My own run of the gate counted the 19 changed files of the other fifteen folders as outside this folder; those folders are this pull request's own. Every other key was 0. The added lines contain no hidden characters.
- Elaboration of `TauCetiRoadmap/QuasiregularMaps/Suggested.lean` (unchanged since the merge base): five `declaration uses sorry` warnings (lines 94, 110, 164, 181, 195), nothing else. The file has no `variable` block, and the ten elaborated signatures lose no binder.
- Record: no layer, heading, item or Lean declaration is removed, retitled or renumbered. The pull request's description agrees with the head for this folder (no id renumbered, Lean files untouched here).

Overlap check: read SobolevMapsBetweenManifolds (Conventions and Layers 1, 3–7), DifferentialGeometry 12.1, PlanarQuasiconformalMaps (the ids it cites here and its §4.2 heading, at this head), and #5316's copy of this README. The Sobolev class, weak differential, norm and Jacobian of a map are owned by SobolevMapsBetweenManifolds and cited here. The linear oriented Jacobian is at the Tau Ceti pin (`Orientation.orientedJacobian`), and SobolevMapsBetweenManifolds §6.1 restates it (C02). The planar theory is owned by PlanarQuasiconformalMaps, unchanged since the previous round. TeichmullerGeometry §7.4 is unchanged and not touched by the change.

Source independence: changed passages only. 22 passages compared (16 *Needs* lines, which hold citations only, and 6 relabelled paragraphs) with 2 sources (HeikkilaPankka2025 §1, p. 1; MartioRickmanVaisala1969 2.20), and with SobolevMapsBetweenManifolds' own wording: none shared beyond formulas. Largest share: MartioRickmanVaisala1969, 26 of 86 locators. Contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's 1981 question. This rests on the README's Downstream consumers and its sources Prywes2019 and HeikkilaPankka2025 (§1, p. 1, read).

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Not verifiable

- Rickman1993, Ch. I, cited in the routes of the sampled §§2.4, 2.5, 2.7 and 4.1: settled as uncertified, cited by locator only.
- Ahlfors2006, Ch. I, cited by §2.10: settled as uncertified.
- The seeded sample items §§6.1, 6.2, 6.4 and 7.2 lie in text the change neither touches nor affects. Only their Heikkilä–Pankka locators were opened (Appendix B, p. 23; Proposition B.1 with proof on p. 24; §1, p. 1), and these match.

## Source issues

- none

## For the human reviewers

- none
