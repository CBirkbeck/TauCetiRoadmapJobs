# FIX-RT-RestrictionSpacesOfStationsPartIV~2

Repair of red-team round 2 (passes a and b) on `packages/RestrictionSpacesOfStationsPartIV`. Both passes return the verdict *accepted* and raise **no finding** (no F-numbered item). Pass a lists two small corrections (C01, C02) and three format notes (N01–N03); pass b lists two format notes (N01, N02). All were checked against the sources named below and applied. The one part not applied as written, the suggestion to mark a `*Needs:*` item "used by the Check only" (~2a/N01), has a section of its own. Pass a's N01 and pass b's N02 report the same pattern, so they were settled together, and the pattern was repaired across the whole README.

## RT-RestrictionSpacesOfStationsPartIV~2a/N01, RT-RestrictionSpacesOfStationsPartIV~2b/N02 (note) — applied differently

Applied, and widened to every section with the same pattern (list below). One suggestion of ~2a/N01 was not applied: listing 1.3 on the `*Needs:*` line of 2.8, marked "used by the Check only". The rules say a `*Needs:*` line lists what a section's statement and route need, and that every sentence of a `*Needs:*` paragraph is read as a need. A "Check only" remark there would be a remark inside the Needs paragraph, which the rules forbid. Listing 1.3 without the remark would claim a need that neither the statement nor the route of 2.8 has: the route of 2.8(a)–(e) cites 1.1, 1.2, 1.5, 2.6 and 2.7, and 1.3 only through 2.7. The Check's use of 1.3(e) is a cross-reference written in the Check itself ("the count of 1.3(e)").

The repaired pattern. A section's statement uses a notion defined in an earlier section that its `*Needs:*` line does not name: F, ι, κ, units of F acting on lattices (1.4); lanes and ind (1.1); I(·) and congruences (1.5); O (2.6); cabins (4.16); representation (3.12). Old → new lines:
- 2.8 +1.4
- 3.10 +1.4
- 3.11 +1.4
- 3.12 +1.4
- 3.13 +1.4 (p^(2m·cl)·sep is a unit of F acting on a lattice)
- 4.17 +1.1, +1.4 (F^Λ, lanes g_X^Λ and P_X(a)^Λ)
- 5.18 +1.1, +1.4 (ind and p^(m_X)·lat in its fourth clause)
- 5.19 +1.1, +1.4, +2.6, +4.16
- 5.20 +1.4
- 5.21 +1.1, +1.4, +1.5, +3.12 (lanes, D_k, springs I(·), "represent" in (c))

The `### Dependencies` paragraphs of Layers 2–5 were changed to match. Every added section comes earlier in the roadmap, so no cycle is possible, and the section check reports 0 findings.

## Small corrections and format notes applied

- **~2a/C01**: Conventions, Numbering paragraph: "the clauses 1.3(g) and the primed clauses" → "the clauses 1.3(g) and 2.8(e) and the primed clauses". Checked against `filed.md`: the Statement of filed §8 has clauses (a)–(d) only. Every other unprimed clause letter of the README matches its filed section; each filed Statement line was compared clause by clause.
- **~2a/C02**: Downstream consumers, RestrictionSpacesOfStationsPartVI: "the polar of two cabins (2.7)" → "the focus of a forking pair (2.7)". Section 2.7 defines the focus f(x, y), and the polar f(c_X, c_Y) is defined in 5.18. The filed text of RestrictionSpacesOfStationsPartVI cites "Part IV: the focus of a forking pair, the Chinese remainder selector (§7)". Its design README cites `RestrictionSpacesOfStationsPartIV §2.7 the focus of a forking pair and the Chinese remainder selector` and does not cite 5.18. "polar" occurs nowhere else in the README outside 5.18.
- **~2a/N02**: 5.19 opening: "Let K be Galois and P a prism at (v, J)." → "Let K be Galois, P a prism at (v, J) and Λ a finite type." Realisation (4.17) is defined only for a finite Λ, and so is `Matrix.mulVec`. No other section uses Λ without declaring it: 0.23, 1.1, 2.9(d), 4.15, 4.17 and 5.21 each declare it.
- **~2a/N03**: Check of 3.11, "Coherence is needed": the witness is added. The values 0 at shift j and 1 at shift k, with exponents 1, have no interpolant, since Ξ_j | r and Ξ_k | r − 1 (1.5(c)) would put 1 in (Ξ_j, Ξ_k) ⊆ (p, u). The values 0 and p have one, r = g·Ξ_j with p = g·Ξ_j + h·Ξ_k, so coherence excludes more than it must.
- **~2b/N01**: Downstream consumers: new first item for RestrictionSpacesOfStationsPartII. It uses the lattice modes, tensor lifts, tensor units at p and universal orders (0.23), and the subring of tensor lifts (0.23(a)). This was read at the head `dcdce48` of that roadmap's package pull request on the board. Its sections 1.6, 4.18 and 4.21 list `RestrictionSpacesOfStationsPartIV 0.23` on their `*Needs:*` lines, its 1.6(a) and 4.18(a) recall the definitions, and 4.18(d) and the route of 4.21(b) use 0.23(a).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Numbering sentence (C01) | filed Statement lines of §§1–21 against the README clauses | filed §8: (a)–(d); README 2.8: (a)–(e); filed §3: (a)–(f), README 1.3: (a)–(g); all other unprimed letters equal | the clauses outside the family's numbering are exactly 1.3(g), 2.8(e), the primed ones and 0.23 | sentence completed |
| 3.11 Check, failing pair | K = ℚ, model R = ℤ_p[[u]], Ξ_j = p − u^(e_j), j < k, e_j = p·e_k; values (0, 1), exponents 1 | an interpolant needs Ξ_j ∣ r and Ξ_k ∣ r − 1, so 1 ∈ (Ξ_j, Ξ_k) = (p, u^(e_k)) ⊆ (p, u), but 1 ∉ (p, u) since (p, u) = m_R is proper | no interpolant, as the Check says | added |
| 3.11 Check, interpolable pair | same model; values (0, p) (\|v(p)\| = 1/p ≤ 1, integral); p = 3, e_k = 1, e_j = 3 | Ξ_j − Ξ_k = u^(e_k)(1 − u^(e_j−e_k)), w = (1 − u^(e_j−e_k))^(−1), p = w·Ξ_j + (1 − w)·Ξ_k; r = w·Ξ_j: Ξ_j ∣ r, r − p = −(1 − w)·Ξ_k | interpolated although 0 ≠ p | added |
| 3.11 Check, inclusion used | j < k and j > k | e_(max(j,k)) = e_k ≤ e_j (1.3(d)), resp. = e_j; so U^(e_j) ∈ (U^(e_(max(j,k)))) and p ∈ (Ξ_j, U^(e_j)) ⊆ (Ξ_j, U^(e_(max(j,k)))) = (Ξ_j, Ξ_k) (1.3(b), c(j, k) = e_(max(j,k))) | true in both orders | — |
| 5.19 with Λ declared finite | Λ empty; Λ = {1} | Λ empty: F^Λ = 0 and φ = 0 realises every message and maps O^Λ = 0 into itself; Λ = {1}: one entry, interpolated by 3.11(c) | statement unchanged in content; realisation (4.17) and `Matrix.mulVec` need finiteness | declared |
| PartVI consumer line (C02) | PartVI filed text and design README | filed "focus of a forking pair … (§7)"; design `§2.7 the focus of a forking pair and the Chinese remainder selector`; no citation of 5.18 | true | replaced |
| PartII consumer line (~2b/N01) | PartII package README at its pull request head | Needs of 1.6, 4.18 and 4.21 cite 0.23; 4.18(d) and 4.21(b) cite 0.23(a) | true | added |
| `*Needs:*` completions | section check; precedence of every added id | each added id (1.1, 1.4, 1.5, 2.6, 3.12, 4.16) is earlier than the section that gains it; 0 findings | no cycle, no unresolved id | added |

## Checks

- `Suggested.lean` is unchanged (no item touches a declaration). `lake env lean packages/RestrictionSpacesOfStationsPartIV/Suggested.lean`, run from the content checkout, gives exit 0 and one warning, `Suggested.lean:71:8: warning: declaration uses 'sorry'` (the theorem `relIndex_canonicalLattice_mul`). No binder changed, so the elaborated types are those of the supplied `signatures.md` and no new `#check @` comparison was needed.
- Dependency check:

      depcheck: 140 roadmaps, 689 edges, 0 problem(s)

  This is the same edge count the two reviews report for the previous head. The added `*Needs:*` items are all internal, and the consumer lines create no supplier edge.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are untouched. No source was fetched, and no source text or machine path was written into the package.

## For the maintainer

- No name that another roadmap cites changed. No section id, clause letter, Lean name or plan entry changed.
- The new consumer line for RestrictionSpacesOfStationsPartII rests on that roadmap's package as it stands under review on the board; it is not yet in the merge order or on main. If its sections stop citing 0.23, the line should go.
- That package also states a section on the integrality of tensor lifts (its 4.21) and says the section belongs in this roadmap's Layer 0. Where it should live is a question for humans (pass b, "For the human reviewers"), and nothing was changed for it. The same holds for both passes' questions on scope under maintainers' decision 1 and on the licence of the openai/math texts.

## Beyond the filed text

The witness pair and the interpolable pair in the Check of 3.11. The consumer line for RestrictionSpacesOfStationsPartII. The `*Needs:*` items added to ten sections. The finite type Λ declared in 5.19, which the filed §19 used (as ι) without declaring. The filed text has no Checks and no consumer list; the rest corrects form.

## Filed text

| filed section | where in the roadmap | carried |
| --- | --- | --- |
| §8 (relaxed lattices) | 2.8 | same; `*Needs:*` line completed with §1.4 (statement unchanged) |
| §10 (branch powers and stitching) | 3.10 | same; `*Needs:*` line completed with §1.4 |
| §11 (interpolation at nodes) | 3.11 | same; `*Needs:*` line completed with §1.4; the README's Check gained its witness (statement unchanged) |
| §12 (the separated lattice) | 3.12 | same; `*Needs:*` line completed with §1.4 |
| §13 (conductor and gap of separation) | 3.13 | same; `*Needs:*` line completed with §1.4 |
| §17 (letters) | 4.17 | same; `*Needs:*` line completed with §§1.1 and 1.4 |
| §18 (two shifts) | 5.18 | same; `*Needs:*` line completed with §§1.1 and 1.4 |
| §19 (one realisation at two shifts) | 5.19 | reworded: the index type of (c), written ι and undeclared in the filed text, is declared "Λ a finite type" in the opening line; `*Needs:*` line completed with §§1.1, 1.4, 2.6 and 4.16 (statement unchanged) |
| §20 (cables and lifted units) | 5.20 | same; `*Needs:*` line completed with §1.4 |
| §21 (trims and the boost) | 5.21 | same; `*Needs:*` line completed with §§1.1, 1.4, 1.5 and 3.12 |
