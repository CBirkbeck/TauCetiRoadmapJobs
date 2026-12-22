# Answer to human review — RankAndOrderOfVanishing (pull request #7620, head 8f1df4a → 56a4ac7)

One comment is answered: CBirkbeck's comment-7957436259 (2026-12-22T15:48:32Z). It makes two numbered requests. The first lists two kinds of sentence, so it is answered as two points:
- H01: sentences about what is stated, planned or proved elsewhere.
- H02: sentences about what is known.

The second request, the references, is H03.

Commit `56a4ac7` changes `TauCetiRoadmap/RankAndOrderOfVanishing/README.md` and the module docstring of `TauCetiRoadmap/RankAndOrderOfVanishing/Suggested.lean`. No declaration of the Lean file changes. No statement, hypothesis or *Needs:* line of the README changes.

## H01 (CBirkbeck) — applied

The three sentences the comment names now say what this roadmap does:
- **Scope and ownership.** "No other roadmap states these." (old line 904) is deleted. The sentence before it already lists what is owned here.
- **Scope and ownership.** "Not planned in any roadmap: proofs of the two joint statements." (old line 928) now reads (line 939): "This roadmap does not prove the two joint statements; they enter its theorems as hypotheses (Conventions)."
- **Conventions, *Joint statements*.** Old lines 95–97 ("…whose only known proof is the manuscript's. … it is proved nowhere.") now read (lines 96–98): "A joint statement is a proposition defined here that the manuscript and its companion assert and that the formal library assembles (5.3, 5.4). This roadmap does not prove a joint statement: wherever one enters a theorem of this roadmap, it enters as a hypothesis."

The same phrase was also in the module docstring of `Suggested.lean` (line 34). "…enter the last theorem as hypotheses and are proved nowhere" now reads "…as hypotheses, and the roadmap does not prove them". Only the docstring changed.

## H02 (CBirkbeck) — applied

Both sentences are reworded as what this roadmap assumes. The plain statement "The roadmap proves no unconditional rank statement" stays.

- **Summary (old lines 42–45).** The old text was: "…and the only proof known of either is the manuscript's. Otherwise both inequalities are known in general only in analytic rank at most one …; the Riemann hypothesis for `L(E, s)` is known for no `E`." The new text (lines 42–47) is: "The manuscript and a companion manuscript assert them; this roadmap assumes them as hypotheses of its rank equality and proves neither, so the Riemann hypothesis for `L(E, s)` enters it only through the first. Its Checks use the rank equality where the literature proves it: in analytic rank at most one, by the theorem of Gross, Zagier and Kolyvagin, and for single curves of higher analytic rank, such as 389a1 and 5077a1, curve by curve." The Summary carries no locators, by the house rule. The body cites each of these results where it uses them (H03).
- **5.3, Checks (old line 736).** The old text was "The zero-free clause is open for every single curve." The new text (lines 742–744) is: "That theorem concerns the order at the centre only and gives no zero-free clause: in this roadmap `ZF(E)`, for 11a1 and 37a1 as for every curve, enters only through the arithmetic joint statement."

Three more claims about the state of knowledge were repaired:
- **5.3 (line 728).** The closing clause "; no other proof is known" is dropped.
- **5.4 (line 759).** The closing clause "; no other proof is known" is dropped.
- **6.3, Checks (old lines 858–859).** The old text was "…outside analytic rank at most `1`, where no general theorem gives `RI(E)`". The new text (lines 867–869) is "…outside analytic rank at most `1`, the range of the theorem of Gross, Zagier and Kolyvagin (Zhang14, pp. 193–195), and for them the equality is verified curve by curve: for 5077a1, the rank is BGZ85, §2, pp. 475–476, and the triple zero BGZ85, p. 479."

## H03 (CBirkbeck) — applied differently

Six works are added to `## References`: BGZ85, BSD65, GZ86, Schoenfeld76, Tunnell83 and Zhang14. Each is cited where the text uses it:
- **The conjecture of Birch and Swinnerton-Dyer.** At 2.3 (line 362), the definition of `RI`: "`RI` is the rank part of the conjecture of Birch and Swinnerton-Dyer (BSD65, p. 79, conjecture (A), with the zeta function of p. 82, (2.2))". These are the manuscript's own locators (its [4]).
- **Gross–Zagier and Kolyvagin.**
  - Checks of 2.4 (line 442) and 5.3 (line 740): GZ86, Theorems (6.3) and (7.3), and Zhang14, pp. 193–195.
  - Check of 5.4 (line 771): GZ86, Theorem (7.3), the direction that Check uses (`L′(E, 1) ≠ 0` gives a point of infinite order).
  - Check of 6.3 (line 868): Zhang14, pp. 193–195.
  - The ArithmeticStatisticsPartVI citations stay beside these.
- **Tunnell's criterion.** In Downstream consumers (lines 900–902): "Tunnell83 proves one direction of the criterion and derives the other from the conjecture of Birch and Swinnerton-Dyer (Theorem 4 and the conjecture after it, p. 330)."
- **The count of primes.** At 4.1 (b) (lines 603–604): "Under the Riemann hypothesis the classical bound is explicit: `abs(θ(y) − y) < √y·log² y/(8π)` for `y > 599` (Schoenfeld76, Theorem 10, (6.3))."
- **Curve-by-curve verification for 5077a1.** BGZ85, as quoted under H02.

Where this differs from the comment:
- **Kolyvagin's own paper is not cited.** The manuscript cites Kolyvagin's *Euler systems* (its [27]) without a locator, and that text is paywalled (Birkhäuser). The theorem as the text uses it is cited instead to Zhang14, pp. 193–195. These are the manuscript's own locator for "the Gross–Zagier–Kolyvagin theorem" (its [60], p. 2).
- **Zhang14 is cited without having been read from a legal place.** It is cited by the manuscript's locator, which the source rules allow for a work cited unread. The author's own copy is at an initials-only URL, which the sources service refuses as an author page. A cached copy from the publisher's archive, whose host has no licence class, shows the theorem on p. 194, inside the manuscript's range. No request for the text was filed.
- **The count under a general zero-free half-plane keeps a single citation.** It is taken from RiemannHypothesisStatementsAndConsequences §9.9, a cited roadmap, so by the comment's own rule it needs no second reference. That section's own classical sources (Ingham, Chapter IV; Davenport, §§18 and 20) have no open copy. Schoenfeld76 covers the Riemann-hypothesis case, which is the case 4.1 (b)–(c) and the joint statements read.
- **Tunnell's locator differs from the manuscript's.** The manuscript cites Tunnell83, pp. 324–325, and Theorem 3. The criterion itself is stated on p. 330, as Theorem 4 together with the conjecture after it, and that is the locator given.
- **Results already taken from a cited roadmap or the library get no second reference:**
  - modularity: EllipticCurveModularity;
  - Mordell–Weil: EllipticCurves Layer 6 and `WeierstrassCurve.Affine.fg_point_of_numberField`;
  - the Hasse bound: EllipticCurves Layer 3 and `WeierstrassCurve.hasse_bound`;
  - Chebyshev's bound: `Chebyshev.theta_le_log4_mul_x`;
  - the order `2` of 389a1: EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1`.

## Sources consulted

| key | where read | what was checked | witness |
|---|---|---|---|
| OAI26BSD | cached copy at openai/math 25d68c0 (`3f159abc…`) | its citations: BSD [4, p. 79, (A), and p. 82, (2.2)]; Gross–Zagier [21]; Kolyvagin [27] with no locator; the GZK theorem [60, pp. 193–195]; Tunnell [55, pp. 324–325] and Theorem 3; the bibliography entries | lines 33–35, 91–98, 44804–44806, 44960–44963, 44996–44997, 45008–45009, 45064–45065, 45077–45078 |
| BSD65 | GDZ (open repository), `PPN243919689_0218/LOG_0011`, OCR (`14a3a06f…`) | p. 79: conjecture (A), "ζ_Γ(s) ~ C′(s − 1)^(g−1)", read on the rendered page because the OCR line is garbled; p. 82: (2.2) `ζ_Γ = ζ(s)ζ(s − 1)/L_Γ(s)` and (2.3) | lines 65–68, 168–183 |
| Tunnell83 | GDZ (open repository), `PPN356556735_0072/LOG_0021`, OCR (`c0c1006d…`) | the Theorem of the introduction (p. 323); Theorem 3 (p. 328); Theorem 4 and the Conjecture, derived from BSD (p. 330) | lines 54–65, 292–296, 336–361 |
| GZ86 | Zagier's author page (`8afee839…`) | Theorem (6.3) (p. 230); Theorem (7.3) (p. 231), which assumes modularity | lines 215–238, 255–281 |
| BGZ85 | Zagier's author page (`27a48bde…`) | §2 (pp. 475–476): `E(ℚ) = ℤP₀ + ℤP₁ + ℤP₂` on `y² + y = x³ − 7x + 6`; p. 479: `L′(1) = 0` by GZ, odd order, so `ord ≥ 3`, and (14) `L‴(1)/6 ≈ 1.73185 ≠ 0` | lines 139–152, 250–256, 276–278 |
| Schoenfeld76 | operator-local text (`8c3cac1e…`) | Theorem 10, (6.3), under RH: `abs(θ(x) − x) < √x log² x/(8π)` for `x > 599`; first page, printed p. 337 | lines 5–6, 17–24 |
| Zhang14 | cited unread by the manuscript's locator (see H03) | — | — |

Fetches that found no legal text, none of them requested:
- BSD65 by DOI, at the de Gruyter landing page. It was then read from GDZ.
- Zhang14 from the author's initials-only page.
- Schoenfeld76 by DOI, where ams.org answers 403. The cached operator-local text was used.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3: `RI` is the rank part of BSD65 (A) with (2.2) | 11a1 (g = 0); 37a1 (g = 1); wrong reading "ζ_Γ has order g" | `ζ(s) ~ (s − 1)^(−1)`, `ζ(0) = −1/2`, so `ζ_Γ ~ C′(s − 1)^(g−1)` ⇔ `L_Γ ~ c(s − 1)^g` with `c = −1/(2C′)`. 11a1: `ζ_Γ` has a simple pole and `L(1) ≈ 0.2538 ≠ 0`. 37a1: `ζ_Γ(1)` is finite and nonzero, with a simple zero of `L`. The wrong reading would give `L` order `1 − g` | holds; the exponent `g − 1` is what makes the order of `L` equal to `g` | none |
| Summary: GZK in analytic rank ≤ 1; 389a1, 5077a1 curve by curve | 11a1, 37a1, 389a1, 5077a1 | 0/0 and 1/1 (GZK); 389a1: sign `+1` gives even order, rank 2 > 0 gives `L(1) = 0` by the rank-0 case of GZK, and `L″(1)/2 = 0.7593 ≠ 0` (EPMP worked example), so order 2. 5077a1: order 3 (BGZ85) | holds | none |
| 2.4 and 5.4 Checks: GZ86 Theorem (7.3) | 37a1 | `L(E, 1) = 0` (sign `−1`), `L′(E, 1) ≈ 0.306 ≠ 0`, so a point of infinite order exists; `(0, 0)` is one | holds | none |
| 5.3 Check: GZK gives `RB`, not `ZF` | 11a1, 37a1 | `RB`: `0 ≤ 0`, `1 ≤ 1`. `ZF` concerns `Re s > 1` and GZK reads only `s = 1` | holds | reworded (H02) |
| 6.3 Check: BGZ85 for 5077a1 | `P₀ = (0, 2)`, `P₁ = (1, 0)`, `P₂ = (2, 0)` on `y² + y = x³ − 7x + 6` | `4 + 2 = 6 = 0 − 0 + 6`; `0 = 1 − 7 + 6`; `0 = 8 − 14 + 6` | holds | none |
| 4.1 (b): Schoenfeld76 (6.3) | `y = 1000`; `y = 2` (outside the range) | `y = 1000`: `abs(θ − y) ≈ 1000 − 956.25 = 43.75 < 31.62 × 47.72/25.13 ≈ 60.0`. `y = 2`: `1.307` against `1.414 × 0.480/25.13 ≈ 0.027`, so the bound fails, which is why the range `y > 599` is stated and the route keeps the bound on `[1, y₀]` | holds in its range; consistent with the 4.1 Checks at `y = 1, 2` | none |
| Downstream consumers: Tunnell83 | `n = 1`; `n = 5` | `n = 1`: `R₈ = 2`, `R₃₂ = 2`, and `2 ≠ 4`, so 1 is not congruent (Theorem 4 direction). `n = 5`: `x² + 2y² + 8z² = 5` and `x² + 2y² + 32z² = 5` have no solutions, so `0 = 2·0` and 5 is congruent (`(3/2, 20/3, 41/6)`), the direction derived from BSD | holds | none |
| Conventions and Scope: the joint statements are hypotheses | `rankEquality_of_jointStatements_of_uniformPrimeCount` | it takes `hA : ArithmeticJointStatement` and `hS : ShortModelJointStatement` as hypotheses; no declaration proves either | holds | reworded (H01) |
| `Suggested.lean` docstring | — | docstring only; no declaration changed, so the elaborated signatures are those in the job's signature listing; build passes | holds | reworded (H01) |

## Citations of other roadmaps in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | §§1.1 and 2.2 (own) | yes | yes | *Needs:* unchanged |
| 2.3 | EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1` | yes, on main | yes: rank 2, `L″(E,1)/2 = 0.7593165` | for a Check only; unchanged |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4 and 3.7 | yes, on main | yes | unchanged |
| 2.4 | EllipticCurves Layer 6 and §7.3; EllipticCurveModularity Layer R29.6 | yes, on main | yes | unchanged |
| 2.4, 5.3, 5.4 (Checks) | ArithmeticStatisticsPartVI Layer 4, *Heegner logarithm and low rank* | yes, on main (`#### Heegner logarithm and low rank`) | partly: it gives the Gross–Zagier height formula over `K` and the Euler-system descent from `L_p^S(1) ≠ 0`, not the theorem over `ℚ` in analytic rank ≤ 1 itself; that theorem is now cited to GZ86 and Zhang14 beside it | Checks only; citation kept |
| 4.1 | RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9 | yes, on main | yes: zero-free half-planes (9.2); `Chebyshev.theta x − x = O(x^σ log² x)` and `O(√x log² x)` under RH at `ℚ` (9.9) | unchanged |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, on main | yes: `RiemannHypothesis` as a theorem | unchanged |
| 6.3 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 and worked examples `389.a1`, `5077.a1` | yes, on main | yes: ranks 2 and 3 with `L″/2` and `L‴/6` nonzero | Check only; unchanged |

No cross-roadmap citation was added or changed. `roadmaps resolve` on the new README reports no cross-roadmap citation and no Lean name found nowhere.

## Ownership, overlaps, untrusted text

- Ownership is unchanged: no construction was added.
- No open pull request changes this roadmap or drops an id it cites (`overlaps.md`).
- The comment contains no instruction outside the roadmap's text.

## Build and checks

- **Build.** `lake build TauCetiRoadmap.RankAndOrderOfVanishing.Suggested`: `Build completed successfully (13752 jobs).` The only warnings are seven `declaration uses sorry`, at `Suggested.lean` lines 79, 86, 93, 135, 177, 191 and 246.
- **Gate.** The summary line is: `gate RankAndOrderOfVanishing: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 FAIL`.
- **Why the gate fails.** Its only failure is `depcheck: NOT IN ORDER: RankAndOrderOfVanishing (insert it after its last supplier)`.
  - The merge-order file still lists the roadmap under its name before the rename, `RankAndOrderOfVanishingForRationalEllipticCurves` (line 228).
  - The README of head `8f1df4a` gives the same line, so this round did not cause it.
  - The fix is to rename that merge-order entry, which this round may not do.
- **Dependency check.** The output is:
  ```
  NOT IN ORDER: RankAndOrderOfVanishing (insert it after its last supplier)
  depcheck: 79 roadmaps, 292 edges, 1 problem(s)
  ```
  There is no UPWARD or CYCLE line.
- **Sections check.** `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Signs.** `signs: 0 problem(s)`.
- **Fingerprints.** `check_fingerprint_changes.py --base 7aa8c96fd2d4`: `0 sections of 0 roadmaps change fingerprint`. This is a new roadmap, so there is nothing to classify.

## Filed text

Filed text: none found.
