# Review of QuasilinearHyperbolicSystems (pull request #5906 at 336a9ad)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired in the text: every attributed "Prove" line now carries a theorem and printed page, statements that differ from the cited theorem are marked as own with a "compare", §1.1 lists how its hypotheses differ from Kato's, and the two disclaimers are gone; the mathematics of the statements is unchanged. There is one small correction and one format note, neither blocking, and one question for the author. None of the seventeen sources could be read from a legal place, so the new locators were checked only for consistency (page ranges, hypotheses named against the README's own statements) and not against the texts: that is left to the human reviewers.

## C01 — The overview says every statement no source proves "in this form" is marked as own, but seven "Prove" lines carry neither a source nor that mark.

A reader of the new sentence in the overview (line 50, "A statement that no source proves in this form is marked 'own statement; compare …'") will take an unmarked statement to be a cited one and look for its locator. The lines that open §2.1 (line 269), §2.2 (line 321), §3.5 (line 560), §5.1 (line 750), §8.1 (line 1110), §9.2 (line 1308) and §10.1 (line 1364) say only "Prove:", and §5.3, §8.4, §10.3 and §10.4 say "own route" without saying whose the statement is.

The smallest change is one clause in the overview: "a 'Prove' line that names no source is an own statement". Alternatively, write "(own statements)" at those seven lines.

## N01 — Kato and Ponce (1988) stands among the main sources and in the References, but no statement cites it.

The commutator estimates of §2.1 would be the place ("compare Kato and Ponce 1988, …"), or the entry can say what it is listed for.

## Questions for the author

- §1.2 cites Kato 1975b, Theorem 6, p. 36, and Pazy, Chapter 6, Theorem 4.6, p. 204, for existence and uniqueness without (A4), and then says that (A4) is Kato's own (A4), (7.5), p. 35. Do Kato's Theorem 6 and Pazy's Theorem 4.6 assume that condition (a bound for `A(t, y)y₀` in `Y`, with `y₀` the centre)? If they do, the statement without (A4) is the roadmap's own extension (its route, by density, is sound), and the list of differences in §1.1 (lines 128–130) would say so. I could not read either text, so this is a question and not a required change.

## Previous findings

- R01 — repaired: lines 49–51, "Every attributed statement cites a theorem and printed page, with the hypotheses that differ"; §1.2 "(A4) is Kato's (A4), (7.5), p. 35"; both disclaimers removed. Locators not checked against the texts (see Not verifiable).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.3 comparison with Sideris' threshold | `n = 3`, `m₀ = 0` in `I_R` | `I_R = ∫₀^∞ dt/(ρ̄(4π/3)(R+σt)⁵) = 3/(16πσρ̄R⁴)`, so `1/I_R = (16π/3)σρ̄R⁴`; cited form has `max ρ₀ ≥ ρ̄` in place of `ρ̄` | "own statement; compare" is the right label | none |
| 7.3, 8.2, 8.3 against the cited Theorem III | orders: §7.3 data `H^{s+1}×Hˢ`, `s > n/2+1`; §8.2 data `Hˢ×H^{s−1}`, `s > n/2+1`, no `∂u` in the metric; §8.3 `s > n/2+2` | with `σ = s − 1`: §8.2 is order `σ > n/2` for `H^{σ+1}×H^σ`, §8.3 is `σ > n/2+1`; §7.3's route has `Y = H^{s+1}×Hˢ`, `X = Hˢ×H^{s−1}` | the three attributions agree with each other and with the routes | none |
| 1.1 list of differences | README's standing hypotheses of Layer 1 | line 105: `Y` reflexive and separable, `X` only Banach; (A1) with `(M, ω)`; `Q` an isomorphism; (A2) has `‖B(t,y) − B(t,y′)‖ ≤ μ_B‖y − y′‖_Y` | the paragraph describes the README's side correctly | none |
| 1.2 statement without (A4) | previous review's rows (Volterra equation, density) | unchanged text; `‖V_v(t,0)x − x‖_X ≤ (Mλ_A‖x‖_Y + Cλ_B‖x‖_X)t` | true; attribution is the open question above | none |
| 7.2 changed line, supplier claim | EllipticSystemsAndElasticity §1.3 on main | constant case "on every open `Ω`"; uniformly continuous case "If `Ω` is bounded" | the line says what the supplier states | none |
| new page numbers against the articles' page ranges | Sideris 475–485; Hughes–Kato–Marsden 273–294 (both from the publishers' records) | cited pp. 477; 276, 282, 284, 286, 287, 290 | inside the ranges | none |

The rows for untouched statements stand as in the previous review, of `256d4dd`; the diff changes no statement, only attributions.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LinearHyperbolicCauchyProblems §§12.1–12.3 | yes | yes | stable families, Kato's theorem, Duhamel |
| 1.2 | LinearHyperbolicCauchyProblems §12.2, §12.3 | yes | yes | as in the previous review |
| 1.3 | LinearHyperbolicCauchyProblems Layer 12 | yes | yes | named in the Dependencies only |
| 2.3 | DispersiveHarmonicAnalysis §1.2 | yes | yes | Littlewood–Paley characterization |
| 2.3 | GeometricWaveEquations §3.4 | yes | yes | classical local theory (composition) |
| 2.3 | IncompressibleFluids §3.3 | yes | yes | product and commutator estimates |
| 3.1 | CompressibleEulerEquations §5.1 | yes | yes | linear energy identity |
| 3.2 | CompressibleEulerEquations §6.2, §7.1 | yes | yes | domains of dependence; integer-order theorem |
| 3.2 | IncompressibleFluids §3.3 | yes | yes | embeddings and algebra |
| 3.2 | LinearHyperbolicCauchyProblems §6.4 | yes | yes | linear Cauchy problem in `Hˢ` |
| 4.2 | CompressibleEulerEquations §1.2 | yes | yes | barotropic system |
| 4.3 | IncompressibleFluids §1.2, §3.4, §6.3 | yes | yes | Leray projection, Aubin–Lions, Euler in `Hˢ` |
| 4.4 | CompressibleEulerEquations §1.2 | yes | yes | barotropic system |
| 4.4 | IncompressibleFluids §1.2, §6.3 | yes | yes | as §4.3 |
| 4.4 | PDE §2.3, §8.3 | yes | yes | Calderón–Zygmund; wave Strichartz |
| 5.2 | CompressibleEulerEquations §1.3, §2.2, §7.2 | yes | yes | full system, symmetrisers, integer order |
| 6.1 | CompressibleEulerEquations §1.2 | yes | yes | barotropic system |
| 6.3 | CompressibleEulerEquations §§1.2–1.3, §2.2, §6.2 | yes | yes | systems, symmetrisers, finite speed |
| 7.1 | EllipticSystemsAndElasticity §1.1 | yes | yes | Legendre–Hadamard condition |
| 7.1 | LinearHyperbolicCauchyProblems Layer 7 | yes | yes | comparison only |
| 7.2 | EllipticSystemsAndElasticity §1.3 | yes | yes | read at this pass, see the table above |
| 7.3 | EllipticSystemsAndElasticity §1.1 | yes | yes | Legendre–Hadamard condition |
| 7.3 | IncompressibleFluids §3.3 | yes | yes | embedding into `C¹_b` |
| 7.3 | LinearHyperbolicCauchyProblems §7.1, §12.1 | yes | yes | comparison; stable families |
| 8.2 | DispersiveHarmonicAnalysis §1.2 | yes | yes | Littlewood–Paley |
| 8.2 | PDE §1.4, §7.1, §7.2 | yes | yes | embeddings, Bernstein, Besov |
| 8.2 | SemilinearWaveEquations §2.4 | yes | yes | comparison only |
| 8.3 | SemilinearWaveEquations §6.3 | yes | yes | comparison only |
| 9.1, 9.3 | EllipticSystemsAndElasticity §1.1 | yes | yes | Legendre–Hadamard condition |

- Source locators checked against the text: 0 of about 55 new ones; no source could be read (see Not verifiable). Two article page ranges were confirmed from the publishers' records.
- Library declarations opened at the pin: 0 new; the diff touches no Lean statement and no library name.
- Cross-roadmap citations resolved: 27 sections in 8 roadmaps on main, all found; EllipticSystemsAndElasticity §1.3 read in full.
- Dependency check: `depcheck: 25 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Automatic checks: every text check passes at this head; nothing changed outside the folder; `Suggested.lean` is unchanged since `256d4dd`. Elaboration: eight `sorry` warnings, no error; the one-tactic probe and the signature comparison of the previous review stand, since the file is the same.
- Pull request text: title and description read against this head. The description now says that the sources are cited by theorem and printed page and that own statements are marked, which is what the head shows; suppliers, the eight theorems and the partial forms are unchanged. No correction.
- Overlap check: read CompressibleEulerEquations, CompressibleEulerEquationsPartII, LinearHyperbolicCauchyProblems, HyperbolicSystemsOfConservationLaws, SemilinearWaveEquations, IncompressibleFluids; nothing shared (as in the previous review; the diff adds no object).
- Source independence: changed passages only; 0 passages compared with 0 sources (none readable); the added text is locators and one-clause descriptions of hypotheses, no statement or proof plan taken from a source; largest share Majda 1984 (about 12 of about 55 locators, at seven statements; Hughes–Kato–Marsden 1977 is next, at eight statements); contents not compared with Majda 1984, whose text and table of contents could not be read; the diff adds, removes and reorders no layer.
- Research link: Layers 1, 3 and 7 are the local theory of Kato (1975) and Hughes, Kato and Marsden (1977); Layer 4 is Klainerman and Majda (1981); Layer 6 is Sideris (1985). The README names the Cauchy problem of general relativity and shock formation as consumers. Rests on the README.

## Not verifiable

- Kato 1975a, Kato 1975b, Hughes–Kato–Marsden 1977, Sideris 1985, Makino–Ukai–Kawashima 1986: Springer, paywalled; not among the texts held locally. The Caltech repository record of Hughes–Kato–Marsden gave no text.
- Sideris 1985 and Ukai 1986 at Project Euclid: the pages returned no readable text.
- Klainerman–Majda 1981 (Wiley) and Bona–Smith 1975 (Royal Society): access refused.
- Marsden–Hughes 1983 at the Caltech repository: the file is served from a host the sources service does not classify; not read.
- Majda, Pazy, Benzoni-Gavage–Serre, Hörmander, Sogge, Taylor, Anile: books with no legal copy that could be read.
- Hence every theorem number, equation number and page added by this change, and every clause saying how a source's hypotheses differ, is unverified against the text.

Automatic checks set aside as false positives: the dependency check's line that the roadmap is not in the merge order (a new roadmap is placed after its last supplier).

## Source issues

- none

## For the human reviewers

- Not tested: Majda 1984 has the largest share of the located citations and could not be read; neither wording nor arrangement was compared with any of the seventeen sources.
- Not tested: about 55 theorem and page locators were added at `336a9ad` (README "Prove" lines of §§1.1–10.2); none could be opened. The description says an AI assistant checked each "on the page"; a spot check by someone holding Kato 1975b, Majda or Hughes–Kato–Marsden is advisable.
- Scope: the description says several routes follow no cited source (§1.1, §2.1, §2.2, §4.4, §5.3, §§6.2–6.3, §§7.1–7.2, §8.2, §9.1, §10.2); the README now marks many statements "own statement; compare …".
- Licence: Marsden–Hughes 1983 is offered by the Caltech repository through a storage host the sources service does not classify; whether that copy may be used is not settled.
