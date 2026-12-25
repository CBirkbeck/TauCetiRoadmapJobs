# FIX-RT-SimultaneousFeasibilityOfPricesPartIII~2

This round settles red-team round 2, passes a and b. Both passes accept the roadmap and raise no finding (no F-numbered remark). Pass a gives one small correction (C01) and one format note (N01). Pass b gives two format notes (N01, N02). Each note was checked against the README, the base design and the source, and each was right, so all four are applied, each in its own section below.

Only `README.md` changed, on seven lines. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-SimultaneousFeasibilityOfPricesPartIII~2a/C01 (small correction) — applied

Check *The diag arithmetic* (5.15): "Without the third ticket, (c) of 4.13 with z = x₁ would need H′(x₁ − Tx₁)" → "Without the third ticket, (d) of 4.13 with z = x₁ would need H′(x₁ − Tx₁)".

Evidence:
- Clause (c) of 4.13 has no translator and no fuelled trace. Its right side is H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)), so the term H′(x₁ − Tx₁) cannot come from (c).
- Clause (d) has the terms H_(τ+{f})(G + f; z − Tx) and H_(τ+{f})(G + f; z − Tx′). At x = x₀, x′ = x₁ and z = x₁, the second of these is H′(x₁ − Tx₁).
- The route of *diag* (5.15) cites (d) too: "by 4.13(d) with A = base({x₂}) and z = x₂".
- Absorption, as soundness asks it (3.8), bounds H′(x − Tx′) only for two distinct tickets. So the Check's point stands once the clause letter is right.

I did not add the reviewer's optional remark that (d) does not apply at A = base({x₁}). That remark concerns one choice of A, and the Check is already true without it.

## RT-SimultaneousFeasibilityOfPricesPartIII~2a/N01 (format note) — applied

Change:
- 2.7 Needs: "§2.5;" → "§§2.4 and 2.5;".
- 4.13 Needs: "§§1.3, 2.4, 2.6, 3.9 and 4.12;" → "§§1.3, 2.4, 2.6, 3.8, 3.9 and 4.12;".
- The Dependencies sentences of Layer 2 ("2.7 needs 2.4 and 2.5; …") and Layer 4 ("4.13 needs 1.3, 2.4, 2.6, 3.8, 3.9 and 4.12; …") were changed to match.

Evidence:
- 2.7 defines a coordinate "of type" as one "typed on the shape of the key". Typed is the predicate of a machine (2.4).
- 4.13(e) is stated for "a safe stage S" with signals "live at the foot". Safe stages and feet are defined in 3.8.
- Neither addition makes a cycle. 2.4 needs no section of this roadmap, and 3.8 needs §§1.1, 2.4, 2.5 and 2.6 only. The section check reports 0 findings (below).

## RT-SimultaneousFeasibilityOfPricesPartIII~2b/N01 (format note) — applied

Classification of 4.13: "(Tao10, Theorem 1.10, inequality (16), p. 5, proved in its Section 2)" → "(Tao10, Theorem 1.10, inequality (16), p. 5, in the form given at the start of its proof in Section 2, p. 8)".

Evidence from the arXiv v5 extraction:
- Theorem 1.10 with (16), dist_R(X, Z) ≤ dist_R(X, Y) + dist_R(Y, Z), is on printed p. 5 (Tao10 lines 195, 218–221).
- The proof in Section 2 begins on printed p. 8 (Tao10 lines 337, 343). It opens by rewriting (16) as H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z (Tao10 lines 374–376).
- The two forms are equivalent by definition (12), dist_R(X, Y) = H(X′ − Y′) − ½H(X′) − ½H(Y′) (Tao10 line 179). The ½H(X) and ½H(Z) terms cancel and leave −H(Y).

The manifest locator ("Theorem 1.10, inequality (16), p. 5, with its proof in Section 2, pp. 8-9") already covers this place, so `sources.toml` is unchanged.

## RT-SimultaneousFeasibilityOfPricesPartIII~2b/N02 (format note) — applied

Conventions, *Inequalities of the scale used by the routes*: "(SimultaneousFeasibilityOfPrices §1.5(b))" → "(SimultaneousFeasibilityOfPrices §1.5(a)–(b))".

Evidence: I read the base design at its board design pull-request head (ccc271d), section 1.5 *The tower of scales*.
- Clause (a) defines a scale with 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G and G^64 ≤ M. It also defines H = M^(J^4), dust = 1/H and fee(v) = dust + v/G^64.
- Clause (b) gives the consequences: M ≥ 2, H positive, dust ≥ 0, and fee(v) ≥ 0.
- So G ≥ L^32 ≥ l^1024, and fee(u) ≥ dust, come from (a). The positivity of dust and M ≥ 1 come from (b). The README line uses both clauses.

## Pattern search

- **Clause letters.** I searched for every citation "4.13(c)", "(c) of 4.13", "4.13(d)" and "4.13(c)–(d)". Line 600 was the only wrong letter. The others (the route of *diag*, the Downstream consumers, Scope, and the comparison in the Classification) name the right clause.
- **Scale citations.** "§1.5(b)" occurred only in the Conventions line. Every other citation of the scale is the bare section, "SimultaneousFeasibilityOfPrices 1.5" on Needs lines, or §1.5 in the supplier contract.
- **Needs lines.** A script scan compared, for every section, the ids of this roadmap that its text uses (outside Needs and Locators) with its Needs line. The only hits beyond the two above were forward pointers, not needs:
  - 1.1's Check mentions 4.11(a) and 3.10.
  - 1.3's arithmetic Check contains the number 2.7.
  - 4.11's junk-value Check mentions 4.12(a).
  - 2.5–2.7, 3.8, 4.12 and 4.13 mention later sections they serve ("used in 5.15").

## Checks run

- **Elaboration.** `lake env lean packages/SimultaneousFeasibilityOfPricesPartIII/Suggested.lean`, run from the content checkout, ended with exit 0 and no output. The file is unchanged and declares nothing, so the `#check @name` comparison had nothing to compare and changed nothing.
- **Dependency check** (`gate --depcheck … --order merge-order/ORDER.txt --movable --content …`):
  ```
  depcheck: 124 roadmaps, 563 edges, 0 problem(s)
  ```
  There is no UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections … --content …`):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
  sections: 0 finding(s) against 453a8e790ad5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Citations** (`roadmaps resolve`): the same two leads as in the worker's `citations.md`, line 33, "ActivationOfProjectedProducts §§1.1" and "SimultaneousFeasibilityOfPrices §1.21". Both are the base roadmaps, which are board designs only (settled in round 1). No Lean name is unresolved.
- **Gate failures listed in the brief:** none.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | SimultaneousFeasibilityOfPrices §1.5(a)–(b) | board design head ccc271d, 1.5 *The tower of scales* | yes | (a): l ≥ J ≥ 10^6, L ≥ l^32, G ≥ L^32, M ≥ G^64, H = M^(J^4), dust = 1/H, fee(v) = dust + v/G^64; (b): M ≥ 2, H > 0, dust ≥ 0, fee(v) ≥ 0 |

The Needs lines of 2.7 and 4.13 gained only ids of this roadmap (§§2.4 and 3.8). Their supplier citations are unchanged and were tabulated by both passes.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, scale line, cited to §1.5(a)–(b) | the lower bounds of (a) at any scale (J = 10^6 itself admits none: G^64 ≥ 10^393216 > 2^(10^6) ≥ M, as the base's own Check says) | l ≥ J ≥ 10^6, so G ≥ L^32 ≥ l^1024 ≥ 10^6144 > 7; M ≥ G^64 ≥ 2; H = M^(J^4) ≥ M ≥ 1 as J^4 ≥ 1; dust = 1/H ∈ (0, 1/2]; fee(u) − dust = u/G^64 ≥ 0 at u ≥ 0, = 0 at u = 0 | every inequality holds; the chain of powers and fee come from (a), M ≥ 2 and H > 0 from (b) | clause range |
| Check *diag arithmetic*, last sentence | 4.13(d) at x = x₀, x′ = x₁, z = x₁; 4.13(c) at the same data | (d): right side H′(x₁ − Tx₀) + H′(x₁ − Tx₁) + p(A + x₁@(−1)) + 7·fee contains H′(x₁ − Tx₁); (c): right side H(G; x₁ − x₀) + H(G; 0) + p(A + x₁@(−1)), with no T and no H′ | the term the Check names is in (d) only; absorption (3.8) pairs distinct tickets, so H′(x₁ − Tx₁) is unbounded by it | (c) → (d) |
| Check *diag arithmetic*, numbers (unchanged) | rate = 1, err = 0.1, fee = 0.01 | 2·1.1 + (−0.9) + 0.07 = 1.37 ≤ 1 + 7·0.11 = 1.77 | holds | none |
| Classification of 4.13, Tao10 locator | (16) through definition (12) for independent X, Y, Z | dist_R(X, Z) = H(X − Z) − ½H(X) − ½H(Z); right side H(X − Y) + H(Y − Z) − ½H(X) − H(Y) − ½H(Z); cancelling gives H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y), the form on printed p. 8 | the README's formula is the p. 8 form, equivalent to (16) on p. 5 | locator wording |
| 2.7 Needs adds §2.4 | the Needs lines of 2.4 and 2.7 | 2.4: suppliers only; 2.7: §§2.4, 2.5; section check 0 findings | no cycle; the "of type" clause uses Typed of 2.4 | Needs and Dependencies |
| 4.13 Needs adds §3.8 | the Needs lines of 3.8 and 4.13 | 3.8: §§1.1, 2.4, 2.5, 2.6; 4.13: §§1.3, 2.4, 2.6, 3.8, 3.9, 4.12; section check 0 findings | no cycle; (e) uses safe stages and feet of 3.8 | Needs and Dependencies |

## For the maintainer

- **Names.** No section id, heading or name changed. Nothing other roadmaps cite is affected.
- **Ownership.** No new object or target was added, so ownership against open work is unchanged. Ownership against open pull requests was not checked again for this round.
- **Sources and manifest.** No new source was cited. The Tao10 locator in the README is narrowed inside the range the manifest already records, and `sources.toml` is unchanged.
- **Base design.** SimultaneousFeasibilityOfPrices was read at its board design pull-request head (ccc271d), read-only.
- **Human reviewers.** The "For the human reviewers" sections of both passes were not acted on. They cover scope (4.13(f)), the order of the two base designs, ownership of the wallets in SimultaneousFeasibilityOfPricesPartII, and the licence of openai/math.
- **Untrusted text.** Neither review contained an instruction outside the roadmap's mathematics.

## Beyond the filed text

§2.4 is added to the Needs line of 2.7, and §3.8 to that of 4.13, with the matching Dependencies sentences. The Tao10 locator in the Classification of 4.13 now names p. 8. The Conventions scale line now cites §1.5(a)–(b). The diag Check of 5.15 names clause (d).

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §7 | 2.7 | same statement; Needs line adds 2.4 (the filed Needs reads "§5; Part I §§1–2, 5, 7", and its "typed" is the machine's predicate of §4) |
| §13 | 4.13 | same statement; Needs line adds 3.8 (filed: "§§3–4, 6, 9, 12"; clause (e) is about a safe stage and its foot, §8); Tao10 locator of the comparison made exact |
| §15 | 5.15 | same statement; one Check's clause letter corrected (c → d) |

The Conventions line on the scale is no numbered filed section; only its citation of the base changed.
