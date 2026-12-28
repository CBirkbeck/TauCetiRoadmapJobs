# FIX-DESIGN-CrystalsAndSyntomicWindows~2

One review (REV-DESIGN-CrystalsAndSyntomicWindows, verdict needs_changes): two findings (F01, F02), two
small corrections (C01, C02), four format notes (N01–N04). Its section "For the human reviewers" and its
"Questions for the author" list no finding and changed nothing.

## F01 (P2) — applied

3.7, last Check: "Milne's … for `N = ker V`" → the vector part is Milne's sequence, up to the sign of the
last map, for `N = ker F_{A^∨}` (height one for `g ≥ 1`, cotangent space `ω_{A^∨}`, Cartier dual
`ker V`); the Check says why `N = ker V` fails (ordinary curve). Plan test `milne` likewise.

## Evidence for F01

MilneADT III, Theorem 5.1 (printed p. 267; MilneADT line 9602, set-up lines 9579–9599) is for `N` of height
one, with sequence `0 → N^D → ω_N → ω_N^(p) → 0` and last map `φ = φ0 − φ1` (Verschiebung minus relative
Frobenius); our `pc` is Frobenius minus `V(u_F)`, hence "up to the sign". Cartier dual: `V` is adjoint to
the Frobenius of the dual (AbelianDualityAndLifting §3.5(b), as 3.4 already cites it) and
`ker f^∨ = (ker f)^D` (AbelianSchemesAndArithmeticModuli §A3.5, read on main; the four open revisions of
that roadmap keep §§A0.3, A3.5 and A4.2). Pattern: the "Nearest text" of 3.4 states the theorem correctly;
the letter `N = ker V` in the route of 3.7 ("Field fibres") is the route's own object and is right.

## F02 (P2) — applied

3.4: "The steps, in the order of the formal library; the box algebra, its step (c), is 1.5." → "The steps
of the route; the box algebra, which (d) and (f) use, is 1.5, and the letter (c) is not used in this
section."

## Evidence for F02

Pattern searched ("order of", "follows the", "formal library's", "chapter"): the other hits (the
Conventions on T2 routes, the route of 1.1(c)) speak of proofs, not of the organisation, and stay. The
order of the clauses is forced by their uses: (e) uses (b); (f) uses (b), (d), (e); (g) uses (b), (f);
(h) uses (a), (g).

## C01 (small correction) — applied

OAI26TCD Section 13.3.1, "p. 68" → "p. 69", in the "Nearest text" of 3.4 and in the `OAI26TCD` locator of
`sources.toml`. Verified: running head "69" at OAI26TCD line 3409; the relation `FV = VF = p` at line 3441.

## C02 (small correction) — applied

1.1, 1.2, 2.3 and 3.4 now carry a needs line after each clause; each old omnibus line became that of the
last clause (3.4: the headline's). The layer Dependencies list supplier ids clause by clause; the
Conventions say so. No id changed; scheduling stays per section. The plan gained the prerequisites the
clause texts use.

## N01 (format note) — applied

"filed"/"new" wording removed: Conventions "family's suppliers" ("the family's citation `§N(x)`"),
"Numbering" (a sibling's citation `§N` maps to 1.1, 1.2, 2.3, 3.4; `§4(c)` is 1.5; 1.6, 3.7 and 1.2(j)
"have no citation of that form"), 1.5 ("The family cites it as `§4(c)`"), Scope ("cited in the clauses
that use them"). Every mapping of ids is kept.

## N02 (format note) — not actionable in this package: the four family suppliers have no README on main or in an open pull request yet

The note makes the change conditional on that. A scratch copy signing one needs line (1.1(l):
`AbelianDualityAndLiftingPartII §1.1(b)`) gave `UNRESOLVED: … AbelianDualityAndLiftingPartII §1.1: no
roadmap has that name`, "1 finding(s) … block". The ids stay signed in the Dependencies paragraphs.

## N03 (format note) — applied

Conventions, "The prime": "except in 1.1(l), …" → "except in the order bound of 1.1(j) and in 1.1(l), …".
1.1(j) states the order bound at a natural number `p`, and its route (growth condition, induction on the
expression) does not use primality.

## N04 (format note) — applied

3.7(c): "strictly henselian local `S`-scheme" now says "(the spectrum of a strictly henselian local ring,
Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, over `S`)". That declaration is added to 3.7's needs line
and to the plan's 3.7 prerequisites. It exists at the pin (TauCeti/RingTheory/Henselian/Strict.lean,
docstring line 23).

## Checks

Dependency check (`gate --candidate … --only CrystalsAndSyntomicWindows`), after the last edit:

```
candidate: CrystalsAndSyntomicWindows is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1022 edges, 0 problem(s)
```

No UPWARD or CYCLE line; the edge count is the review's (1022), so the clause needs lines added no edge.

Section check (`gate --sections …`), run after the last edit:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against e06496c41be7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: the same three leads as before (AbelianDualityAndLiftingPartII,
AbelianDualityAndLifting, NeronModelsAndHeights: board targets without a README, cited as the review set
aside); no Lean name found nowhere.

Lean: a design has no `Suggested.lean`; nothing was elaborated, and no `#check @` file applies this round.

## Adversarial pass (new and changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.7 Check, Milne's `N = ker F_{A^∨}` | ordinary elliptic curve over `𝔽̄_p`; supersingular; `g = 0` | ordinary: `N ≅ μ_p` (height 1, `ω_N` rank 1), `N^D ≅ ℤ/p ≅ ker V`, Milne's map `t ↦ t − t^p`, ours `t ↦ t^p − mt`; supersingular: `N = α_p = N^D = ker V`, map `t ↦ t^p` (`m = 0`); `g = 0`: `N = 0`, height 0, excluded by "for `g ≥ 1`" | holds, sign opposite | "up to the sign", "`g ≥ 1`" |
| 3.7 Check, wrong variant `N = ker V` | ordinary curve; supersingular curve | ordinary: `ker V ≅ ℤ/p` étale, `F_N` bijective so no finite height, `ω_N = 0` against middle term `𝔾_a`; supersingular: `α_p` self-dual, so the wrong `N` passes there | wrong variant fails only for ordinary `C`, as stated | Check names the ordinary curve |
| 3.7 Check, cotangent space of `ker F_{A^∨}` | `g = 1`, local coordinate `x` at the origin of `A^∨` | ideal of `ker F` is `(x^p) ⊂ (x)²` for `p ≥ 2`, so `I/I² = (x)/(x²)` = `ω_{A^∨}` | holds for every prime | none |
| 3.4 sentence on the steps | the clause uses | (e) uses (b), 2.3(d); (f) uses (b), (d), (e); (g) uses (b), (f); (h) uses (a), (g) | the order is forced by the clauses, not by a source | reworded (F02) |
| Conventions "The prime" with 1.1(j) | `p = 0`, `p = 1` in the order bound | `p = 0`: weak completion is `A`, take `a = x`, `c ≥ −ord f(x)`; `p = 1`: every `a` is congruent, take `a = 0` | holds at every natural number | 1.1(j) added (N03) |
| 3.7(c) strictly henselian | `S`-scheme `Spec 𝔽̄_p` over `S = Spec 𝔽_p`; `Spec 𝔽_p` | `𝔽̄_p` strictly henselian, `𝔽_p` not (residue field not separably closed) | notion is Tau Ceti's | named (N04) |
| OAI26TCD locator | running heads | line 3399: §13.3.1 starts under head 68; line 3409: head 69; line 3441: `FV = VF = p` | p. 69 | C01 |
| Clause needs lines | each clause's text against its needs line and the plan | 35 lines; additions to the plan where the text uses more (e.g. 1.1(f)(i), (h), (i), (l) say "reduction": AbelianDualityAndLiftingPartII §1.1(b); 2.3(h) uses `Fr` of (b); 3.4(g) uses `M` of 2.3(h) and descent of (b)); union per section ⊇ the old omnibus line | no need lost; 0 section findings | C02 |

## Beyond the filed text

- 3.7's last Check (3.7 is the design's own section) now cites AbelianDualityAndLifting §3.5(b) and
  AbelianSchemesAndArithmeticModuli §A3.5 for the Cartier dual of `ker F_{A^∨}`.
- Needs lines per clause in 1.1, 1.2, 2.3 and 3.4 (form only), and clause-level Dependencies sentences.

## For the maintainers

- No name or id that another roadmap cites changed. The family's filed citations `§1`–`§4` still map to
  1.1, 1.2, 2.3 and 3.4 as the Conventions say, and `§4(c)` still maps to 1.5.
- The review's questions for the author are not settled here: Jouanolou's device stays cited as
  TransferToTheTorus's planned addition to SchemeAndStackFoundations §4.1, and `L_f` stays a completion
  with the Amice-ring identification as a comparison.
- When the four family suppliers reach main, their ids can move onto the needs lines (N02).

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| §1 | 1.1 | reworded: needs per clause (C02); the order bound of (j) named in the Conventions (N03); statements unchanged |
| §2 | 1.2 | reworded: needs per clause (C02); statements unchanged |
| §3 | 2.3 | reworded: needs per clause (C02); statements unchanged |
| §4 | 3.4 (and 1.5 for §4(c)) | reworded: the filed sentence "The steps, in the order of the Lean" no longer says the order follows the formal library (F02; no statement touched); needs per clause (C02); OAI26TCD page 69 (C01); 1.5's pointer to `§4(c)` reworded (N01) |

## Doubts about the filed text

None.
