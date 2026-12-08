# FIX-DESIGN-LocalUniformization~5: repair of the round-4 review

Review settled: `REV-DESIGN-LocalUniformization~4` (finding F01; small corrections C01, C02; format
notes N01–N03). The review's text calls its finding "R01" in two places (the cone paragraph and the
last row of its table); that is F01. Files changed: `packages/LocalUniformization/design/README.md`,
`packages/LocalUniformization/design/plan.json`, `packages/LocalUniformization/sources.toml`.

## F01 (P2) — applied

§7.2, route: "write `Y = V(I)` with `I` the annihilator of an element (Lemma 2.2.2), and blow up
`I + (aˡ)`" → inside `W = Spec A/(t₁, …, t_n)` the prime cutting out `Y` is `Ann(c)` for a lift `c` of
`bˡ` (Lemma 2.2.2); blow up `V(t₁, …, t_n, a)`, and `V(t₁, …, t_n, a²)` for the logarithmic clause;
strict transform, regularity and the strict normal crossings divisor via Lemma 2.2.4 (i)–(iii).

Verification. The finding is right. In T24 the annihilator statement is made in `C = A/(t)`, for the
prime `J = I·C` (T24 lines 319–326: Lemma 2.2.2 is applied to `C`, `J`, with `c` a lift of `bˡ`), and the
centre is `V(t, a)` for a lift `a ∈ A` of `c` (T24 line 326), `V(t, a²)` in case (ii) (T24 lines
358–359). Lemma 2.2.4 (T24 lines 253–264) blows up `I_Z + (a)` with `I_Z` the ideal of the subscheme
whose strict transform it computes, here `(t)`. The review's counterexample to the old text holds:
for `A = k[x, y]_{(x, y)}`, `I = (y)` is not the annihilator of any element of the domain `A` (those are
`0` and `A`).

The new route, step by step, at the generality of §7.2:
- `W` and `Y` agree at `η`: `O_{W,η} = O_{X,η}/(t) = κ(η) = O_{Y,η}`, as the `tᵢ` generate the maximal
  ideal of `O_{X,η}`; so `J_η = 0`, and since `J` is finitely generated some `s ∈ C ∖ J` kills `J`,
  `C_s ≅ B_b` for its image `b ≠ 0`, and `Y_b` is open in `W`. This is all Lemma 2.2.2 needs in the
  first clause (T24 instead fixes a large divisor off which `(X, D)` is regular, T24 lines 314–317;
  either choice works). In the second clause `b` is an equation of `E` and openness is T24's argument
  from the hypothesis on `Y ∖ E` (T24 lines 321–324).
- `J = Ann(c)` prime and `c ∉ J` give `J = Ann(c²)` (`xc² = 0` ⇒ `xc ∈ J` ⇒ `x ∈ J`), so Lemma 2.2.4
  (iii) applies to `a` and to `a²`: the strict transform of `W` is `Y`, cut out by the `tᵢ/a` (`tᵢ/a²`).
- Regularity: `η` is off the centre (`a` maps to `bˡ ≠ 0` at `η`), so `dim O_{X′,η} = n`; with
  `dim O_{X′,x′} ≥ ht + dim` of the quotient, `n + dim O_{Y,x}` generators of `m_{x′}` make it regular
  (T24 lines 336–340).
- Second clause: the `a²`-chart is the `a`-chart of the blow-up of the `a`-chart along `(t/a, a)`, and
  Lemma 2.2.4 (ii) makes `a` a unit times `∏ sⱼˡ` near `x′` (T24 lines 365–375).

Pattern searched: "annihilat", "aˡ", "Lemma 2.2" in the README and the plan; §7.2's route is the only
occurrence (the plan's 7.2 has no route text). §7.2's *Needs:* and Layer 7's Dependencies now list
Tau Ceti `Ideal.affineBlowup`, the chart the route computes in, and the plan's 7.2 lists it as well.
§7.3's route cites §7.2 as a whole and is unchanged.

## C01 (small correction) — applied

§0.4: the identity now carries the locator HS06 Theorem B.3.2 over the base ring `k` (HS06 lines
18558–18560, printed p. 415: for `R` universally catenary and `S` a finitely generated extension domain,
`ht Q + trdeg κ(Q)/κ(Q ∩ R) = ht(Q ∩ R) + trdeg_R S`; with `R = k` and `S_Q` the given local ring this is
`dim R + trdeg(κ_R/k) = trdeg(F/k)`). The plan's 0.4 locator "JM12 §3.2, discussion before Proposition
3.7" → the same HS06 locator. The review is right that the JM12 passage (JM12 lines 1098–1109) is the
birational formula `dim O_{Y,η} = dim O_{X,ξ} − trdeg(k(η)/k(ξ))`. The manifest's HS06 entry gains
Theorem B.3.2 and `cited_for` §0.4; References add Theorem B.3.2.

## C02 (small correction) — applied

§1.3: Sally's theorem no longer assumes that `S` dominates `R`; one sentence derives it: Cohen's
inequality with `trdeg_R S = 0` (IntegralClosureOfIdealsAndReductionsPartII §8.1 (b), which is stated
for every extension domain, finitely generated or not) gives `d = ht m_S ≤ ht(m_S ∩ R) ≤ d`, so
`m_S ∩ R = m`. §2.4: "and `T` dominates `R`" → "(`T` then dominates `R`, as in §1.3)", with §8.1 (b)
added to its *Needs:*. Plan 1.3 and 2.4: hypothesis dropped, clause added, §8.1 prerequisite on 2.4.
This matches HS06 Theorem 8.8.1 (HS06 lines 7937–7939) and Theorem 14.5.2 with its proof (HS06 lines
12568–12573). New Check in §1.3 (and plan test `unequal_dimension`): `k[x, y]_{(x, y)} ⊆ k[x, y]_{(x)}`
have one fraction field but dimensions `2` and `1`, and `(x) ≠ m`, so equal dimension is what forces
domination. Pattern searched: the other "dominated by" hypotheses (§§3.5, 4.3, 5.2) concern a
valuation ring or rings of unequal dimension, where domination is not automatic.

## N01 (format note) — applied

§7.2 gains the cone as a second Check: `z² = xy`, `Y = V(x, z)`, `t = z`; `J = (x) = Ann(y)`, `a = y`,
centre `V(z, y)`, `y`-chart `Spec k[y, z′]`, strict transform `V(z′) ≅ Y`. It also says which natural
centres fail: `(x, z)` (regular, empty strict transform) and `V(z)` (identity). The first Check is kept
and recomputed with the new route (`0 = Ann(1)`, `a = 1`). Plan 7.2 gains test `cone`.

## N02 (format note) — applied

Conventions, "Function fields and models": a field extension is *separable* as in DefectOfValuedFields,
Conventions (Mathlib `Algebra.IsTranscendentalSeparable`); for the finitely generated extensions here,
the residue extensions of Layer 5 among them (finitely generated by DefectOfValuedFields §8.1), this is
having a separating transcendence basis (`Algebra.IsSeparablyGenerated`). This is KK05's usage
(KK05 lines 281–283). Contracts: DefectOfValuedFields Conventions now lists "separable extensions", and
the Mathlib list names both classes (`Mathlib/FieldTheory/TranscendentalSeparable.lean`, lines 35 and
72 at the pin).

## N03 (format note) — applied

References, JM12: "§3.1, Propositions 3.1, 3.7" → "§3.1, Proposition 3.1; §3.2, Proposition 3.7" (JM12
§3.2 begins at JM12 line 1088, Proposition 3.7 at line 1110). The manifest already had this locator.

## Checks

- Dependency check (`gate --candidate … --only LocalUniformization`), output:

      candidate: LocalUniformization is not in the merge order yet; checked as if placed after IntegralClosureOfIdealsAndReductionsPartII (the intake inserts it when its design is accepted)
      depcheck: 45 roadmaps, 197 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The counts differ from the review's (50, 223) because they come
  from a different index; the edges this round adds (IntegralClosureOfIdealsAndReductionsPartII §8.1 on
  §2.4, DefectOfValuedFields Conventions) go to suppliers this roadmap already named.
- Plan validator (`design.validate_plan`): no errors; summary "8 layers, 34 targets, 80 tests, 1 gap (1
  for suppliers)" (78 → 80 tests: `unequal_dimension` on 1.3, `cone` on 7.2).
- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere.
  `Ideal.affineBlowup` (`TauCeti/RingTheory/Ideal/AffineBlowup.lean` line 64), `Algebra.IsSeparablyGenerated`
  and `Algebra.IsTranscendentalSeparable` were opened at the pins by hand.
- No LaTeX delimiters, no unbalanced code spans, no line over 106 characters in the edited text.
- `Suggested.lean`: none at the design stage, so nothing was elaborated and no `#check` was run.
- Gate failures listed by the brief: none.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §7.2 route, choice of `b` (first clause) | `A²`, `Y = V(y)`; cone, `Y = V(x, z)`; `n = 0`: `X = Spec k[x, y]/(xy)` local, `Y = V(x)` | `W = Y`, `b = 1`; `W = V(z) = Y ∪ V(y, z)`, `b = y`, `Y_y` open in `W`; `O_{X,η} = k(y)`, `W = X`, `b = y` | holds |
| §7.2 route, `J = Ann(c)` | the three instances | `0 = Ann(1)`; `(x) = Ann(y)` in `k[x, y]/(xy)`; `(x) = Ann(y)` in `A` | holds |
| §7.2 route, centre and chart | the three instances | unit ideal, identity; `V(z, y)`, chart `k[y, z′]` with `x = z′²y`, `z = z′y`; `V(y)` (a zero divisor), chart `A/(x) = k[y]` | regular at `x′`, strict transform `≅ Y` in all three |
| §7.2 route, dimension count | cone; `n = 0` | `1 + 1 ≤ dim k[y, z′]_{(y, z′)} = 2`; `0 + 1 ≤ 1` | holds |
| §7.2 route, `a²` (second clause) | cone with `E = V_Y(y)` | `a² = y²`, chart `z = z″y²`, `x = z″²y³`, ring `k[y, z″]`; reduced preimage of `V(z)` is `V(z″y)`, snc | holds |
| §7.2 Check, wrong centres | cone, centres `(x, z)` and `(z)` | charts `k[x, z/x]` (`y = (z/x)²x`), `k[x/z, y]` (`z = (x/z)y`, `x = (x/z)²y`), strict transform `Bl_0(Y) = ∅`; `(z)` invertible, blow-up the identity, vertex singular | each fails one conclusion |
| §0.4 with HS06 B.3.2 | `S = k[x, y]`, `Q = (x)`, `(x, y)`, `0` | `1 + 1 = 2`, `2 + 0 = 2`, `0 + 2 = 2` | holds |
| §1.3 domination | `R = k[x, y]_{(x, y)} ⊊ k[x, y/x]_{(x, y/x)}`; `d = 1`; `k[x, y]_{(x)}` | `x, y = x·(y/x) ∈ m_S`, `2 ≤ ht m = 2`; two DVRs `R ⊊ S` with one fraction field do not exist (a DVR is maximal for domination); `(x) ≠ m`, dimension `1 ≠ 2` | holds; last is the new Check |
| §2.4 domination | `T = k[x, y/x²]_{(x, y/x²)}`; `T = R` | `x, y = x²·(y/x²) ∈ m_T`; chain of length `0` | holds |
| Conventions, separable | `k(t^{1/p})/𝔽_p(t)`; `k(y/x)/k`; `F/k` over perfect `k` | algebraic, not separable, so not `IsTranscendentalSeparable`; basis `{y/x}`, separably generated; separable (Mathlib instance for perfect `k` and `EssFiniteType`) | agrees with §§3.4, 5.1, 5.5 Checks |

## Questions for the author (the review's)

- §5.6, the published KK09: unchanged. The statement leaves out the residue clause, so it does not
  depend on the published wording.

## Sources

Read this round: T24 Lemmas 2.2.2, 2.2.4, 2.2.6 and §2.2.5 (T24 lines 226–386); JM12 §3.2 (JM12 lines
1088–1112); HS06 Theorems 8.8.1, 14.5.2 with proof, B.2.5, B.3.2 (HS06 lines 7930–7945, 12558–12580,
18516–18560); KK05 Theorem 5.3, proof (KK05 lines 272–286). No new source key; no text requested, so
`needs-references.toml` was not written. The HS06 entry of `sources.toml` gains Theorem B.3.2 and
`cited_for` §0.4.

## For the maintainer

- No Lean name, layer id, section id or heading changed; no other roadmap cites a changed id.
- Ownership: no new object is stated. The domination clause cites IntegralClosureOfIdealsAndReductionsPartII
  §8.1 (b) and the separability convention cites DefectOfValuedFields, Conventions, both already
  suppliers of this roadmap (open pull requests, as before).
