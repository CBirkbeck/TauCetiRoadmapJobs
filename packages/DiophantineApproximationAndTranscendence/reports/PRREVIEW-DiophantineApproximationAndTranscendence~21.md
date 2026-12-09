# Review of DiophantineApproximationAndTranscendence (pull request #4811 at dbb3079)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 15 changed lines since `7d85c93`. The change adds §5.8 and the CDT reference; I checked its statement, proof route, three Checks, citations, supplier edges, the record against the merge base and the build. The statement and the Checks are correct, but the route rests on the Bombieri–André and Katz theorems, which no target, supplier section or pinned declaration states (P1); its density step is false as written, because density one among the primes of K does not force rational exponents (P2); and the new edge to ConformalMappingPartII makes the two roadmaps supply each other (P2). There are three small corrections, among them an id collision with eight open pull requests that add a different §5.8, and one format note; nothing is left for a human to decide.

## R01 (P1) — The two theorems that §5.8's proof composes are stated nowhere: not as targets here, not in a supplier section, not as pinned declarations

An implementer of §5.8 has to prove the Bombieri–André theorem and Katz's monodromy theorem without a statement, hypotheses or primary locator for either, so the section's route is unowned.

The *Needs:* line of §5.8 (README line 3850) lists §5.3, PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3: the definitions of the p-curvature and of its nilpotence and the continuation of solutions, but neither theorem. PCurvature's Scope and ownership, under "Left to other roadmaps", says the relation between Galochkin's condition and nilpotent p-curvature "is outside this roadmap". A search of main and of the open roadmap pull requests for Bombieri–André, Katz's monodromy theorem, global nilpotence and Galochkin's condition finds no other owner. The section's only locator is CDT, proof of Theorem 7.3.3 (pp. 690–691). That proof does not prove the theorems: it cites them. It also credits the Bombieri–André theorem only with the step from Galochkin's condition to Bombieri's condition of finite generic global inverse radius (citing DGS94, Theorem VII.2.1). It derives global nilpotence from that condition, and it cites Katz 1970 for quasi-unipotent local monodromy. The sketch's third input is that a simple-pole system with residue R has local monodromy with eigenvalues exp(2πiλ). The sketch cites nothing for it, although ComplexComparisonPartII C5.6 states it on main: local monodromy is conjugate to exp(−2πi Res), stated for residues without integer differences, which is enough after a shearing.

The smallest change is to state the inputs in §5.8 as targets, each with its hypotheses and a primary locator:

- (a) Galochkin's condition implies nilpotent p-curvature of the reductions, in the sense that R02 settles. This is the Bombieri–André theorem as CDT cites it, DGS94, Theorem VII.2.1, together with the step from Bombieri's condition to nilpotence.
- (b) Katz's theorem: a connection on a smooth curve over a number field whose reductions have nilpotent p-curvature, in that sense, is regular singular at every point, with quasi-unipotent local monodromy (Katz 1970, Theorem 13.0, p. 225).

Then cite ComplexComparisonPartII C5.6 for the comparison of residue and monodromy. Declaring (a) and (b) as supplier gaps with a named supplier would also settle this.

## R02 (P2) — The density step is false as written: reductions that lie in the prime field at a set of primes of K of Dirichlet density one do not make an exponent rational

Followed literally, the sketch passes through a false lemma. The rationality argument needs the condition at every prime above a density-one set of rational primes, not at a density-one set of primes of K.

The sketch (line 3842) says that Galochkin's condition gives nilpotence "for a set of primes 𝔭 of K of Dirichlet density one". It then says this yields exponents "whose reductions modulo 𝔭 lie in the prime field for a set of 𝔭 of density one, hence rational". A counterexample:

- Take K = ℚ(√2) and the system z·y′ = √2·y (T = z, M = √2).
- At an odd prime 𝔭 of degree one, √2 ≡ c ∈ 𝔽_p. By the rank-one formula of PCurvature §1.4, the p-curvature of y′ = (c/z)y is (c − c^p)·z^(−p) = 0.
- The primes of degree one have Dirichlet density one in K, because those of degree two contribute only the convergent sum Σ p^(−2s).
- Yet the exponent at 0 is √2, and the monodromy exp(2πi√2) is not a root of unity.

The statement of §5.8 is not affected, because this system fails Galochkin's condition. Here P_m = binom(√2, m), and for every prime p ≤ m that is inert in K the denominator of P_m contains p^(v_p(m!)). Separately, Katz 1970, Theorem 13.0 (p. 225) assumes global nilpotence, which (9.1) (p. 209) defines as nilpotence at every prime that is not invertible on the base, not on a set of density one.

The smallest change is to take the density over rational primes. Write "at every prime 𝔭 of K above p, for all rational primes p outside a set S with Σ_(p∈S) log p/p < ∞", the notion Bost 2001 uses (§3.4, p. 189). Rationality then follows from Chebotarev: an irrational exponent is moved by the Frobenius at a positive density of rational primes. If the cited theorem gives nilpotence at all but finitely many 𝔭 (see the question below), say that instead. For the Katz step, cite the version whose hypothesis is the one stated. The system T = z, M = √2 would make a good negative-control Check. ModularFormsPartII §7.9 and its contract for §5.8, in this pull request, repeat the density-one wording and would follow.

## R03 (P2) — §5.8's edge to ConformalMappingPartII §0.3 makes the two roadmaps supply each other

ConformalMappingPartII consumes this roadmap and now also supplies it, so the single direction of supply between them is lost.

On main, ConformalMappingPartII §§0.1–0.4 have *Needs:* lines on DiophantineApproximationAndTranscendence §5.1, and its supplier contracts have a subsection "From TauCetiRoadmap.DiophantineApproximationAndTranscendence". The *Needs:* line of §5.8 (line 3850) adds ConformalMappingPartII §0.3. The dependency check passes only because the graph of sections is acyclic (§5.8 → ConformalMappingPartII §0.3 → §5.1); the description itself says that the pair now cite each other. §5.8 uses §0.3 for one thing only: to define the local monodromy as continuation once around ξ.

The smallest change is to drop ConformalMappingPartII §0.3 and take the local monodromy of a simple-pole system from ComplexComparisonPartII C5.6. That roadmap does not cite this one, and it is the same citation that R01 asks for.

## C01 — Eight open pull requests add a different §5.8 to this README, and no merge order is stated

At the same place, the end of Layer 5, #4172 and the seven pull requests built on it (#4186, #4189, #4349, #4355, #4396, #4628, #4629) add "### 5.8 Chudnovsky's theorem" and "### 5.9 André's theorem and the Galochkin–Chudnovsky theorem". This pull request adds a §5.8 with another subject. Whichever merges second gets a textual conflict and a duplicate id, and ModularFormsPartII §7.9 in this pull request cites §5.8 by number. For this README, the description's sentence "The additions sit at the ends of layers, away from existing text" does not hold. Say which merges first. If those pull requests go first, this section would become §5.10, and ModularFormsPartII §7.9, its Layer 7 dependencies and its contract would cite §5.10.

## C02 — Layer 5's dependency list and the supplier contracts do not name the new suppliers

§5.8 consumes PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3. The Layer 5 "### Dependencies" paragraph (line 3858) and the "From other roadmaps" paragraph of the supplier contracts still list only the earlier suppliers, so a reader of either learns nothing of the new edges. Add PCurvature to both, and whichever monodromy supplier R03 settles on.

## C03 — The description says that each supplier gained a line naming its new consumer, but this README gained none

The description says "the only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer". The change to this README is §5.8 and the CDT reference only, and "Downstream consumers" does not name ModularFormsPartII. Either add the consumer there, or say in the description that no such line was added here.

## N01 — The bound in the second Check of §5.8 can be made exact

2^m·binom(1/2, m) = (−1)^(m−1)·C_(m−1)/2^(m−1), where C_k are the Catalan numbers; m = 1, 2, 3, 4 give 1, −1/2, 1/2, −5/8. So q_s = 2^(s−1) already works, and the Check would no longer leave the bound lcm(1, …, s) ≤ C^s unstated.

## Questions for the author

- At the generality of §5.3's condition, does the Bombieri–André step give nilpotence at all but finitely many primes (CDT's "globally nilpotent", which is Katz's sense), or only at the primes above a density-one set of rational primes? CDT cites DGS94, Theorems VII.2.1 and III.2.3(ii), which I could not read. The answer decides the wording of the repair in R02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §5.8 statement: regular singular, rational exponents | T=1−z, M=1; T=2z, M=1; T=z, M=√2 | residues −1 at 1 and 1 at ∞; 1/2 at 0 and −1/2 at ∞; √2 irrational, condition fails | holds |
| "for every such P" | y′=y/(2z), P=1 and P=z | residues 1/2 and −1/2: differ by an integer, both rational | holds |
| monodromy clause | z^(1/2); c/(1−z) | eigenvalue exp(2πi·1/2) = −1; trivial | holds |
| Fuchs's criterion clause | (1−z)y′−y at 1 and ∞; y′−y at ∞ | 1 ≤ 1; t(1−t)y_t−y: 1 ≤ 1, indicial root 1; −t²y_t−y: 2 > 1, irregular | holds |
| density step of the route | K=ℚ(√2), zy′=√2y, odd 𝔭 of degree one | ψ = (c−c^p)z^(−p) = 0; degree-one density 1; exponent √2 | false: R02 |
| Katz input | Katz 1970 (9.1), 13.0 | hypothesis: nilpotent at every p not invertible on the base | density version misattributed: R02 |
| Bombieri–André input | CDT pp. 690–691 | Galochkin ⇒ ρ < ∞ ⇒ globally nilpotent, all by citation | stated nowhere: R01 |
| Check 1 | T=1−z, M=1 | dy/dt = −y/t at 1; dy/dt = y/(t(1−t)) at ∞; P_m = 1, q_s = 1 | true |
| Check 2 | T=2z, M=1 | P_1..P_4 = 1, −1/2, 1/2, −5/8 = ±C_(m−1)/2^(m−1); q_s ≤ 6^s | true (N01) |
| Check 3 | T=1, M=1 | q_s = s!; dw/dt = −w/t² at ∞; e^(1/t) not of moderate growth | true |
| edge to ConformalMappingPartII | its §§0.1–0.4 need §5.1 | §5.8 → CMPII §0.3 → §5.1 | mutual supply: R03 |

- Source locators checked against the text: CDT, proof of Theorem 7.3.3, pp. 690–691, and the journal data (vol. 38, pp. 627–702), on the author's copy; Katz 1970, (9.1) p. 209 and Theorem 13.0 p. 225; Bost 2001, §3.4 p. 189. No target of the seeded sample is §5.8 or cites it, so the sample lies outside the changed text.
- Library declarations opened: Tau Ceti `TauCeti.IsAnalyticContinuationAlong` (`TauCeti/Analysis/Complex/Conformal/Continuation/Basic.lean`), which ConformalMappingPartII §0.3 builds on.
- Cross-roadmap citations resolved on main: PCurvature §§1.1, 1.5 and its scope; ConformalMappingPartII §0.3 and its §§0.1–0.4 *Needs:* lines and contract; ComplexComparisonPartII C5.6. At this head: ModularFormsPartII §7.9 and its contract.
- The record: from the merge base to the head, no layer or item is removed, retitled or renumbered (6 layers). No id this README cites is dropped by an open pull request. Nine open pull requests conflict textually with this README, eight of them with a §5.8 of another subject (C01).
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. The 7 Lean names that the citation resolver could not find are all declared in `Suggested.lean`, in untouched text.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 46 `sorry` warnings and the `#check` pins, and nothing else. This change does not touch `Suggested.lean`. §5.8 is not a headline of the summary, and its carriers (Galochkin's condition, regular singularity, local monodromy) are not available at the pins.
- Downstream use: the contract of ModularFormsPartII §7.9 for §5.8 has 4 clauses: a Galochkin system over ℚ̄(x) → §5.3; regular singular at every point → §5.8; rational exponents → §5.8; quasi-unipotent local monodromy → §5.8, through ConformalMappingPartII §0.3 (R03).

Overlap check: read SubspaceTheorem, HeightsAndUnits (Completed) and LinearFormsInLogarithms; none of them states Galochkin's condition, the p-curvature, regular singularities or local monodromy, so they share nothing with §5.8. The owners of §5.8's objects are this roadmap (§5.3), PCurvature (Layer 1) and ComplexComparisonPartII (C5.6).

Source independence: changed passages only; 6 passages of §5.8 (statement, proof sketch, three Checks, the reference entry) compared with 2 sources (CDT pp. 690–691; Katz 1970 §§9, 13); none shared beyond the theorems' names. The largest share of the README's locators is E19, about 164 of 444 parenthetical locators. Contents were not compared, since no layer is added, removed or reordered.

Research link: §5.8 is the step from Galochkin's condition to quasi-unipotent monodromy that Calegari, Dimitrov and Tang (2025) use for their Theorem 7.3.3, consumed by ModularFormsPartII §7.9. The headline theorems (Roth, Schmidt's Subspace theorem, Evertse–Schlickewei–Schmidt 2002, Baker, Siegel–Shidlovskii, Nesterenko) are research results the README summary names. This rests on the README and on CDT p. 691.

## Not verifiable

- DGS94 (Dwork, Gerotto, Sullivan, *An introduction to G-functions*, 1994), Theorems VII.2.1 and III.2.3(ii), which CDT cites for the two inputs: not in the sources cache, and I know of no open copy. The README does not cite it.

## Source issues

- none

## For the human reviewers

- none
