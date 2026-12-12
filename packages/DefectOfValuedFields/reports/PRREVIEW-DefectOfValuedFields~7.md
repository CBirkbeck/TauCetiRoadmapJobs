# Review of DefectOfValuedFields (pull request #5442 at 0668b63)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `ca148cb`, and of the title and description against this head. The one mathematical change, the Check of §5.4 that repeated its first bullet becoming that bullet's route, was recomputed and read against K10a's proof of Theorem 1.11: it is correct, and the description now states it and the *Needs:* line §5.6 gains. Accepted with no findings and no small corrections; two format notes carried from the previous review, one on untouched text. Nothing is left for a human to decide.

## N01 — The Checks moved into §5.6 keep references written for their old place

Under "Checks for §3.3." (line 1059), "the second assertion of the second bullet" can be read as a bullet of §5.6, and "§5.6, Checks" (lines 1062 and 1071) points at the section the Check now stands in. "Of §3.3's second bullet" and "the second Check of this section" would be unambiguous.

## N02 — Untouched text: README §1.5, Checks: both Checks have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

In the Checks of §1.5 (lines 384–386), `ℚ_p((t))` with `L = K(√t)` has `d = d′ = d̄ = 1`, and composing with a trivial `V̄` also has `d̄ = 1`. A Check that separates the product formula from `d = d′`: `k = 𝔽_p(t, sᵖ)ʰ` (`t`-adic), `K = k((π))` with the composite valuation, `L = K(s)`. Then `e′ = 1`, `f′ = p`, `d′ = 1`, while `ē = f̄ = 1`, `d̄ = p`, and `d = p = 1·p`. The change does not touch §1.5; this is for a separate pull request.

## Previous findings

The previous review (of `ca148cb`) had no findings; its two small corrections and two format notes are accounted for here.

- C01 — repaired: the duplicate Check of §5.4 is gone; its content is the route of the first bullet (lines 961–969), "Route for the last two assertions (K10a, proof of Theorem 1.11): …", recomputed below.
- C02 — repaired: the description now says "5.6's *Needs:* gains AxKochenErshov §3.5 (for the Checks), which 3.3's loses" and describes the Check of 5.3 as becoming a route, not as moved unchanged.
- N01 — not repaired: lines 1059, 1062 and 1071 read as before; written again as N01.
- N02 — not repaired: lines 384–386 are untouched; written again as N02.

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result | Change |
|---|---|---|---|---|---|
| §5.4 route: `Γ_K` is `p`-divisible | `γ < 0`, `γ ∉ pΓ_K`, `v(a) = γ` | `Xᵖ − X − a` has no root in `K` | root `ϑ` has `v(ϑ) < 0`, so `v(ϑᵖ) = γ`, `v(ϑ) = γ/p ∉ Γ_K`; `γ ∉ pΓ` iff `−γ ∉ pΓ`, so a negative `γ` exists | holds | none |
| §5.4 route: residue field perfect | `a = c/tᵖ`, `v(t) > 0`, `c̄` not a `p`-th power | no root in `K` | `y = tϑ` satisfies `yᵖ − t^{p−1}y = c`, `v(y) = 0`, `ȳᵖ = c̄`; a root in `K` makes `c̄` a `p`-th power | holds | none |
| §5.4 route: purely inseparable extensions immediate, for `K` and `K̂` | `K^{1/p}` | immediate | value group `(1/p)Γ_K = Γ_K`, residue field `k^{1/p} = k`; `K̂/K` immediate (§4.1), so the same for `K̂` | holds | none |
| §5.4 route: perfect hull inside `K̂`; `K̂` perfect | against §5.3's corollary and K10a Lemma 4.8, Corollaries 4.7, 4.9 | §5.3 for `K`; §5.3 for `K̂` with the first assertion | no Artin–Schreier extension ⇒ no dependent defect extension ⇒ immediate purely inseparable extensions lie in the completion (K10a lines 1396–1398); completion of `K̂` is `K̂`; K10a lines 1426–1440 | holds | none |
| §5.4 last sentence of the route | `K` separably closed | no Artin–Schreier extension; perfect hull = algebraic closure | `Xᵖ − X − a` is separable; `Kᵃ/K` purely inseparable when `K = Kˢᵉᵖ` | holds | none |
| §5.3 Check that remains | `η ∈ K̂ ∖ K` | no `b` works | `ε = dist(η, K)` lies above `Γ̃_K`, so `(p − 1)v(b) + v(η) > pε` is impossible | holds | none |

The rows of the previous review for the untouched statements stand as in that review, of `ca148cb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | AxKochenErshov §2.3 | yes, on main | yes: every valued field has an immediate maximal extension | unchanged citation; the new route does not use it |
| §5.4 | LocalFieldsRamificationPartII §5.1 | yes, on main | yes: composed valuations, coarsenings `V = U.ofPrime P` | unchanged |
| §5.4 | LocalFieldsRamificationPartII §2.8 (Checks) | yes, on main | yes: `Lʰ = L·Kʰ` | unchanged |

- Source locators checked against the text: 4 (K10a Theorem 1.11 at line 268; Corollary 4.7 at lines 1396–1398; Lemma 4.8 at lines 1399–1418; the proof of Theorem 1.11 with Corollary 4.9 at lines 1421–1440). Of the seeded sample only §5.4 falls in the changed passages. The README flags no locator as unverified.
- The route's inputs are owned: §5.3 (corollary on dependent defect) and §4.1 (the completion is immediate) are in §5.4's *Needs:*; the `p`-divisibility and perfectness are argued in the route itself, where K10a cites another paper.
- Record: against the merge base `eb02585`, no heading and no layer is removed, retitled or added; `Suggested.lean` is unchanged, so no declaration and no library claim changes.
- Cross-roadmap citations resolved on main: 3 (table above). No roadmap on main cites §§3.3, 5.3, 5.4 or 5.6 of this roadmap.
- Automatic checks: all pass for this folder. Dependency check: `depcheck: 37 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the nine roadmap folders the pull request names, nothing changes.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, no other message.
- Title and description against this head: every sentence on this folder holds (§2.3 needs §2.1 only; the Checks for §3.3 and §5.2 stand in §5.6 with unchanged text; §5.6's *Needs:* gains AxKochenErshov §3.5; §§3.3, 5.2, 5.3 and Layer 3's Dependencies lose the Check-only entries; the Check of §5.3 is the route of §5.4's first bullet). The pull request revises a roadmap on main, removes no section and no declaration, and adds no supplier.
- Overlaps: one other open pull request changes this roadmap (metadata) and merges cleanly; no id cited here is dropped elsewhere, and this change drops none.

Overlap check: read AxKochenErshov, LocalFieldsRamificationPartII and PadicallyClosedFields (on main) at the sections the changed text cites; nothing shared is touched by the change. Owners as before: AxKochenErshov for maximal and algebraically maximal fields and the perfect-hull example, LocalFieldsRamificationPartII for henselization, composite valuations and the tower laws, PadicallyClosedFields §0.3 for the degree formula of `p`-valued fields.

Source independence: changed passages only; 1 passage (the route of §5.4's first bullet) compared with 1 source (K10a, proof of Theorem 1.11 and Corollaries 4.7, 4.9); nothing shared beyond "`p`-divisible value group and perfect residue field", which the mathematics forces, and the argument for it is the README's own. Largest share K10a (as counted earlier, 74 of 300 source mentions; not recounted). No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers 2 and 8 (defectless fields, generalized stability, inertial generation) and Layer 9 (henselian rationality) are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009); Layers 5 and 7 are the classification of prime-degree defect extensions used for deeply ramified fields (Kuhlmann–Rzepka 2023). Rests on the README's summary and KR23 §1.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are settled as uncertified, no text held; none is cited in the changed passage.
- The description's repository-wide counts (142 cycle groups on main, 131 with the change) were not recomputed.
- The description's sentences on the eight other roadmap folders were not checked here; each folder has its own review.

Automatic checks set aside as false positives: the citation resolver's one lead, the name of §2.4's theorem that a henselian defectless field is algebraically maximal, which this roadmap's own `Suggested.lean` declares (the resolver searched only the pinned libraries); and, in a rerun of the checks on this folder alone, the report of the pull request's eight other roadmap folders as changes outside the folder, which are the pull request's own and reviewed separately.

## Source issues

- none

## For the human reviewers

- none
