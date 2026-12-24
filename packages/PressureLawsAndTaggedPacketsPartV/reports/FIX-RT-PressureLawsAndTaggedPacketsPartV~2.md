# FIX-RT-PressureLawsAndTaggedPacketsPartV~2: red-team round 2 repaired

Both passes raise the same finding (the unsigned citation of PressureLawsAndTaggedPacketsPartIV). It is settled once below. The small corrections of both passes are applied. The format note asks for no edit.

## RT-PressureLawsAndTaggedPacketsPartV~2a/F01, RT-PressureLawsAndTaggedPacketsPartV~2b/F01 (P2) — applied

Old → new: `PressureLawsAndTaggedPacketsPartIV 1.1` → `PressureLawsAndTaggedPacketsPartIV §1.1` in two places, the `*Needs:*` line of 1.2 and the Dependencies of Layer 1. Nothing else changed: the prose citations (Conventions, routes, Scope) and the `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV` bullets were signed already.

Why the earlier reason has lapsed:
- The package repair declined this because Part IV had no roadmap pull request, so a signed id could not resolve.
- Part IV is now an open roadmap pull request at head 3406cbf. Its README has `### 1.1 Consequences of the flow laws`, with the three test definitions and clauses (o) and (a)–(f), read there.
- Part IV stands at line 536 of the merge order, before this roadmap (566), so the edge is not upward.
- The section check now lists `PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf)` among the roadmaps it reads, with 0 findings (output below).

Pattern search: no other cross-roadmap id in the README or in the addition unit follows a roadmap's name without a sign (searched with `[A-Z][a-z]+[A-Z][A-Za-z]+,? (and )?[0-9]+\.[0-9]+`).

## Small corrections

- **~2a/C01 (the word "wall"): applied.** In 3.7(a), "the wall of PressureLawsAndTaggedPackets §2.4 for the normal tilt_l(t)" now reads "the vanishing condition of the first clause of Angular (PressureLawsAndTaggedPackets §2.4) for the normal tilt_l(t), which we call the *wall* of tilt_l(t), such cells U lying *beyond* it". Checked at Part I head 4300cfd: §2.4 never uses the word. Its first clause asks proj_(G,U)(g ∘ f) = 0 on horizontally bounded cells with ⟨n, q⟩ ≥ c > 0. The later uses in 3.7 ("and the wall", "beyond the wall of tilt_l(t)") now have a definition.
- **~2b/C01 (Part XII states the same inequality): applied.** The Scope paragraph on Part XI §3.8(a) now adds "PressureLawsAndTaggedPacketsPartXII §0.8(a) states the same inequality for the same combine", and "It is the case" now reads "Each is the case". Checked at Part XII head 496b84bc1: §0.8(a) defines combine(x, X, y, Y) as the entropy of join(X, Y) on the context of the two desks, as Part XI §3.8(a) does at 820666f, and states H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z). The paragraph is prose in Scope, so it adds no needs edge.
- **~2b/C02 (the route of 1.2(a)–(b) needs clause (d)): applied.** "clauses (a)–(c) and (f)" now reads "clauses (a)–(d) and (f)". The list of laws used gains "the growth bound Q(s, u) ≤ x·ent_c(f) for x ≥ 0 and u ≤ exact(D, f) with u shifted by −x below reveals(s), which at u = t ∘ f, D = r and x = r − d gives the StartsGE bound by (r − d)·ent(x)". The review is right:
  - Clause (b) of Part IV bounds rank(x, v, t) only by Σ_i (r − s_i)·e_i.
  - That sum exceeds (r − d)·ent(x) for a constant signal on a desk with e > 0.
  - The third statement of Part IV §1.1(d), with the zero test, gives the bound: t ≤ exact(r, id) for t bounded by r, so t ∘ f ≤ exact(r, f); t ∘ f shifted by −(r − d) is bounded by d ≤ s_i, so it lies below reveals(s); and Q(v, s, 0) = 0 by (a).

  The status of (b) stays T2.

## Format notes

- **~2a/N01 and ~2b/N01 (two additions take EntropyAndSourceCoding §1.4): no edit needed.** The second of the two to merge renumbers its addition and its citations. Here those are README lines 118, 122, 459 and 465 and the contract bullet, plus the Tao10 note in `sources.toml`.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(b) StartsGE bound via Part IV §1.1(d) | one desk, entropy e > 0, constant f, s = d, r = d + 1 | (d) gives ≤ (r − d)·ent(f) = 1·0 = 0; directly, t ∘ f is a pull-back along a constant map, so ≤ reveals(s) by (o) and Q = 0 by (a); clause (b) alone gives only 1·e > 0 | bound holds; (d) is needed | route cites (d) |
| same | injective f, one desk, s = d, t = exact(r, id) | Q = (r − d)·e by (b); (d) bound (r − d)·ent(f) = (r − d)·e | equality, agrees with the FullAt law | none |
| same | injective f, s = d + 1, r = d + 2, t = exact(r, id) | Q = (r − s)·e = e ≤ (r − d)·e = 2e | true | none |
| same | r = d | bound 0 = the StartsGE zero law for t bounded by d | consistent | none |
| 3.7(a) wall wording | normal tilt_l(t) = (t, 1), t ∈ ℝ | (t, 1) ≠ 0 for every t, so Angular's first clause (n ≠ 0) applies; the barrier asks finite places only, Angular gives every place | definition matches the source clause; claims of 3.7(a) unchanged | none beyond the wording |
| Scope: Part XI §3.8(a) and Part XII §0.8(a) are a case of 1.2(e) | x ↦ deck of (y, Y), z ↦ deck of (x, X), w ↦ deck of (z, Z), starts 0 | first corollary of 1.2(e): ent(Y) + ent(X + Z) ≤ ent(Y + X) + ent(−Y + Z), i.e. H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z) | same inequality | none |
| same, degenerate | Y = 0 | H_y(0) = 0, combine(y, 0, z, Z) = H_z(Z): combine(x, X, z, Z) ≤ H_x(X) + H_z(Z), which is subadditivity | true | none |

`Suggested.lean` is unchanged and declares nothing, so there is no `#check @` signature to compare. The addition unit and its `.lean` file are unchanged.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, head 4300cfd (`### 1.6 Reads, tests and recoverability`, `### 1.7 Flows, contexts, dominance and rebates`, `### 1.8 The flow laws`) | yes: reads, tests, ≤, exact reads; flows, contexts, Q, ent, reveals; the flow laws | unchanged citation |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head 3406cbf (`### 1.1 Consequences of the flow laws`) | yes: bounded, shifted and additive tests; (a) monotonicity and vanishing below reveals; (b) the reveal law; (c) the common shift; (d) the growth bounds, third statement used for StartsGE; (e) the triangular law with its equality case; (f) the calculus of ent | now signed |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4 | yes, head 4300cfd (`### 1.5`, `### 1.9`, `### 2.3 Grading`, `### 2.4 Angular`) | yes: Carries; desks; Grading's desk and merge clause; Angular's first clause with flankFee and the vanishing condition now named the wall | wording only |
| Scope and ownership (prose, no needs line) | PressureLawsAndTaggedPacketsPartXII §0.8(a) | yes, head 496b84bc1 (`### 0.8 Independent sums, rigs and swaps`) | yes: combine and the Ruzsa inequality in the form quoted | comparison only; Part XII is earlier in the merge order (line 63) |

## Checks

Elaboration, `lake env lean packages/PressureLawsAndTaggedPacketsPartV/Suggested.lean` from the content checkout: exit 0, no output. The file is unchanged and still has no declaration.

Dependency check:

    depcheck: 108 roadmaps, 495 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Part IV is now among the roadmaps the check reads. There is no gate failure to repair.

## Notes for the maintainer

- The edge 1.2 → PressureLawsAndTaggedPacketsPartIV §1.1 is now read by the tools. This roadmap needs Part IV's pull request to merge first, as it already needs Parts I, III and XI and ArithmeticTensorProductFormulaPartX.
- No name another roadmap cites changed. No section id, heading or declaration changed.
- Two additions take EntropyAndSourceCoding §1.4 (N01); the order of the merges decides which one is renumbered.

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| §2 (Needs: "Part IV §1 (the consequences of the flow laws)") | 1.2, `*Needs:*` and Layer 1 Dependencies | same: the citation follows Part IV's numbering to its section 1.1, now with its sign |
| §2 (Route: "Part IV §1(a)–(c), (f)") | 1.2, route of (a)–(b) | corrected: RT-PressureLawsAndTaggedPacketsPartV~2b/C02. Filed "(a)–(c), (f)" → "(a)–(d) and (f)", with the growth bound added to the laws used, because the StartsGE bound of (b) needs Part IV §1.1(d) |
| §7(a) ("the wall of Part I §5(c) for the normal tilt_l(t)") | 3.7(a) | reworded (~2a/C01): the vanishing condition of the first clause of Angular (PressureLawsAndTaggedPackets §2.4), named the wall here; the statement is unchanged |

## Beyond the filed text

- Scope and ownership: the clause that PressureLawsAndTaggedPacketsPartXII §0.8(a) states the same Ruzsa inequality as Part XI §3.8(a), as a case of 1.2(e).

## Doubts about the filed text

None.
