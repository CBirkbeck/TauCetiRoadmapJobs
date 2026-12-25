# FIX-RT-SimultaneousArithmeticRealizationPartIII~2: repair of red-team round 2

Reviews: RT-SimultaneousArithmeticRealizationPartIII~2a and RT-SimultaneousArithmeticRealizationPartIII~2b, both of head c117eff, both "accepted".

Neither review raises a finding (no R or F item). Each lists small corrections and format notes; I verified all seven, none is wrong, and each is applied, in the sections below. The question for the author in ~2b is answered after them.

## RT-SimultaneousArithmeticRealizationPartIII~2a/C01 (small correction) — applied

3.15, route of (c), "Transfer": the recall "H_τ(G, f) ≤ H_(τ+{root})(G + exact(0, sym), …)" → "a foot X of a trace τ₀ and a seat … whose root lies outside roots(τ₀): H_τ₀(X, f) ≤ H_(τ₀+{root})(X + exact(0, sym), …)", with the instance τ₀ = start({root of tray}), X = exact(0, χ), seat the tank. 3.15(c) itself is unchanged.

Evidence: SimultaneousArithmeticRealizationPartII §3.7 at its head 31ebd7a states (c) "under the hypotheses of (a)": τ good for U, f live at U, root(w) ∉ roots(τ). The section's own τ already contains the tank's root, so the recall read with the section's τ and G was not the instance used. With the instance, the left side is the fourth bullet's entropy and the right side is at τ and G. I wrote X, not the reviewer's U, because the README writes feet X throughout (1.4, 2.9, 2.10) and uses U for cells. G now stands in 3.15 only for exact(0, χ) + exact(0, φ), so the Letters bullet still holds.

## RT-SimultaneousArithmeticRealizationPartIII~2a/C02 (small correction) — applied

Layer 2 Dependencies paragraph, which ran from 2.5 to 2.12 → it gains "2.20 needs PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9.", copied from the needs line of 2.20.

Evidence: I compared every needs line with its entry; 2.20 was the only section without one.

## RT-SimultaneousArithmeticRealizationPartIII~2a/N01 (format note) — applied

Needs lines and Dependencies entries: 2.6 gains PressureLawsAndTaggedPackets §2.1; 2.7 and 2.9 gain PressureLawsAndTaggedPacketsPartIII §3.7 (for 2.7(e) and 2.9(b)); 3.15 and 3.16 gain both. Contract under PressureLawsAndTaggedPacketsPartIII: "Used in 2.8(d), …" → it first names the PrismAPI clauses 2.7(e), 2.8(d) and (f), 2.9(b), 2.11(a) and (c), 2.20, 3.15(c) and (d), 3.16(b).

Evidence: I searched every section for "WAPI" and "PrismAPI". The sections lacking the defining section were exactly those the note names. 2.5(e) only points to 2.20, whose needs line already has §3.7, so 2.5 is unchanged. In the contract, the uses of §§3.8 and 4.9 are kept as they were. Both supplier sections exist at their heads with the same subjects as before: PressureLawsAndTaggedPackets `### 2.1 The world rules` (4300cfd, defining WAPI) and PressureLawsAndTaggedPacketsPartIII `### 3.7 Witt prisms` (2c122f3, the prism statement). No new roadmap edge.

## RT-SimultaneousArithmeticRealizationPartIII~2a/N02 (format note) — applied

`sources.toml`, OAI26TSF: `cited_for = ["Summary", "3.17"]` → `cited_for = ["Layer 1", "3.17"]`.

Evidence: the Summary does not cite the manuscript. The opening of Layer 1 does, citing Theorem 8.40 (2) and the paragraph "Realization".

## RT-SimultaneousArithmeticRealizationPartIII~2b/C01 (small correction) — applied

Conventions, "The suppliers' numbering", row of SimultaneousArithmeticRealizationPartII, middle cell: "4(b) (inlets and the traffic of a kit)" → "4(b) (joint packets; the family cites it for inlets and the traffic of a kit, which that section itself takes from PressureLawsAndTaggedPacketsPartIV §2.2)". Where the citation is sent is unchanged.

Evidence: at 31ebd7a that roadmap's `### 2.4 Joint packets` uses traffic in clause (b) and cites PressureLawsAndTaggedPacketsPartIV §2.2 for it.

## RT-SimultaneousArithmeticRealizationPartIII~2b/C02 (small correction) — applied

0.19, Check "The rebasing keeps the slope": "while its rebasing by κ ↦ −κ(1), the promotion, has slope e(x)" → "while the promotion, which is this residual with the configuration 0 attached and then rebased by κ ↦ −κ(1), has slope e(x) by (c)". The Check's conclusion is unchanged.

Evidence: by the definitions of 0.19 the promotion is the flight along the identity at the configuration 0, which is the residual with 0 attached and then rebased. The attachment moves the residual's record scale from κ(0) to κ(1).

## RT-SimultaneousArithmeticRealizationPartIII~2b/N01 (format note) — applied

`sources.toml`, OAI26lib locator: the RankCircuits/DeskTheory list "(Extension, Attach, Rebase, Edge, Flight, Support, Traffic, Estate, Credit, …)" → it also names Sees, Ready, Liquidity and Grading, after Estate.

Evidence: the README cites DT/Sees.lean, DT/Ready.lean, DT/Liquidity.lean and DT/Grading.lean in the routes of 0.19(f), 1.1(b) and (c), 1.2(c), 1.3(b)(iv) and 2.12(a). I compared the remaining LEX, ANG, MK, GT and W files the README cites with the locator, and none is missing.

## Question for the author (~2b)

SimultaneousArithmeticRealizationPartII lists joint packets (its 2.4(b)) among what this roadmap uses, and no section here cites it. Nothing here is changed. 3.16(a) takes the carrying of costumes into the product from the inlets of 0.19(e) and traffic (PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a)), with 2.7(c). It takes heights and slopes of the product from PressureLawsAndTaggedPacketsPartIV §2.2 and the Conventions. Each of these is cited and states what is used. SimultaneousArithmeticRealizationPartII §2.4(b) states the same carrying for joint packets, so it would be a second route, not a missing one. Whether that roadmap's consumer line should be shortened is a question for its own folder, which this package does not edit.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.15(c), recall of the return trip | τ₀ = start({root of tray}), X = exact(0, χ), seat the tank (sym = φ); the rejected reading τ₀ = τ, X = G | roots(τ₀) = {root of tray} ∌ root of tank, so the hypothesis holds; τ₀ + {root of tank} = τ and X + exact(0, φ) = G, so the right side is H_τ(G, out) + (xCap − val) + 6b₀·xCap. With (b) at s = 10⁻⁶: 8s¹⁰ = 8·10⁻⁶⁰ ≤ s⁹ = 10⁻⁵⁴ and s⁹·s⁻³ = 10⁻³⁶ ≤ s⁵ = 10⁻³⁰, giving λ·e(P) ≤ H_τ(G, out) + s⁵·#r·λ. The rejected reading fails its hypothesis: root of tank ∈ roots(τ) | true; the conclusion of (c) is reached | letters of the recall only |
| 0.19, Check "the rebasing keeps the slope" | stock x with e(x) = log 2; the clock κ = (2, 1, …) | residual along id: H(id) = 0, and its record rec(1, id) sits at depth κ(0) = 2. After attaching 0, the residual's scales move up by one, so the record sits at κ(1) of the new clock, and rebasing by −κ(1) brings it to depth 0: slope e(x) = 0.693147 by (c). Rebasing the bare residual by −κ(1) = −1 leaves the record at depth 2 − 1 = 1 ≠ 0 | the corrected wording matches the definitions; the wrong model is the one the reviewer describes | wording only |
| Conventions table, SimultaneousArithmeticRealizationPartII 4(b) | that roadmap at 31ebd7a | heading `### 2.4 Joint packets`; clause (b): "if the kit has traffic (PressureLawsAndTaggedPacketsPartIV §2.2) … Carries(d_(x_i), id; m(c), pr_i)" | the new cell is true | cell reworded |
| Needs lines of 2.6, 2.7, 2.9, 3.15, 3.16 and the Dependencies of Layers 2 and 3 | every section, searched for "WAPI" and "PrismAPI" | WAPI in 0.19, 1.1, 1.4, 2.5, 2.6, 2.7, 2.10, 2.11, 2.12, 3.14, 3.15, 3.16, and §2.1 is now on every one of these needs lines. PrismAPI in 2.5 (pointer to 2.20), 2.7, 2.8, 2.9, 2.11, 2.20, 3.15, 3.16, and §3.7 is on every needs line but 2.5's, whose clause is 2.20 | the needs lines and Dependencies entries agree item by item; section check 0 findings | sections added |
| Contract sentence, PressureLawsAndTaggedPacketsPartIII | clauses that say "under PrismAPI" | 2.5(e) = 2.20, 2.7(e), 2.8(d), 2.8(f), 2.9(b), 2.11(a), 2.11(c), 3.15(c), 3.15(d), 3.16(b); 2.11(b) is a definition without it | the sentence names exactly these | sentence corrected |

## Checks

- **Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean`, run from the content checkout: no output, exit 0. `Suggested.lean` is unchanged and declares nothing. Its docstring still says why none of the three headline theorems can be stated at the pins. With no declaration there is nothing for a `#check` pass to compare, so none was run.
- **Dependency check.** Output: `depcheck: 131 roadmaps, 620 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check.** Output:
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)`
  - `sections: 0 finding(s) against 3f5cf2645209 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Gate failures listed in the brief:** none were listed.
- `design/plan.json`, `additions.json`, `metadata.toml` and `Suggested.lean` are unchanged. The edits are in `README.md` and `sources.toml` only.

## For the maintainer

- No name that another roadmap cites has changed: no section id, clause letter or heading. SimultaneousArithmeticRealizationPartIV cites 1.4(a), (b), (d), 2.7(c), 2.12(a), 3.13(a), (b) and 3.16(b) here, and all are untouched.
- No new supplier edge. The sections added to needs lines belong to roadmaps already on those lines.
- Ownership against open work: no construction was added, so no new ownership question arises.

## Beyond the filed text

Nothing new beyond what the earlier rounds list. This round adds:
- the 2.20 entry of the Layer 2 Dependencies;
- the defining sections of WAPI and PrismAPI on five needs lines;
- the PrismAPI clause list in the supplier contract.

All three are bookkeeping of prerequisites the statements already had.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Opening paragraph "Owned elsewhere and not restated" (the entry "Part II §4(b) (inlets, the traffic of a kit)") | Conventions, "The suppliers' numbering", last row of the table | reworded (~2b/C01): the cell says that the family's 4(b) is joint packets, cited for inlets and traffic, which it takes from PressureLawsAndTaggedPacketsPartIV §2.2; where the citation is sent is unchanged |
| §5 (haze), clause (e) | 2.20, entry in the Layer 2 Dependencies | same statement; Dependencies entry added (~2a/C02) |
| §6 (walls and broadening) | 2.6, Needs and Dependencies | same statement; PressureLawsAndTaggedPackets §2.1 added (~2a/N01) |
| §7 (lit and washed letters; costumes) | 2.7, Needs and Dependencies | same statement; PressureLawsAndTaggedPacketsPartIII §3.7 added (~2a/N01) |
| §9 (shades) | 2.9, Needs and Dependencies | same statement; PressureLawsAndTaggedPacketsPartIII §3.7 added (~2a/N01) |
| §15 (flights), route of (c) | 3.15, route (c) "Transfer", Needs and Dependencies | corrected: RT-SimultaneousArithmeticRealizationPartIII~2a/C01 (the recall was already corrected: ~1a/C03). Filed: "for input-typed f live at a foot G and a seat of the multiplier pads with a new root: H_τ(G, f) ≤ H_(τ+{root})(G + exact(0, sym), output(f, sym)) + …". New: "for input-typed f live at a foot X of a trace τ₀ and a seat … whose root lies outside roots(τ₀): H_τ₀(X, f) ≤ H_(τ₀+{root})(X + exact(0, sym), output(f, sym)) + …", with the instance τ₀ = start({root of tray}), X = exact(0, χ), the tank. PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §3.7 added to Needs (~2a/N01). Statements (b)–(d) unchanged |
| §16 (pools and the initial stock) | 3.16, Needs and Dependencies | same statements; PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §3.7 added (~2a/N01) |

No other filed section is touched. The Check of 0.19 (~2b/C02) belongs to the planned addition "a calculus of reels", not to a filed section, and its statement is unchanged.
