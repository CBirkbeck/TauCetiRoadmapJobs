# FIX-RT-AbelianDualityAndLifting~1

This round answers the two red-team passes of round 1, `RT-AbelianDualityAndLifting~1a` and
`RT-AbelianDualityAndLifting~1b`. Neither pass has a finding (P1 or P2). Together they raise five small
corrections and four format notes, with one overlap in each kind. Every item is settled below:

- eight are applied;
- one format note (`~1b/N01`) is disputed, with a negative control.

Files changed:

- `packages/AbelianDualityAndLifting/README.md`;
- two docstrings of `packages/AbelianDualityAndLifting/Suggested.lean`, with no change to any statement;
- one sentence of the unit `additions/multiplication-etale-over-base.md`.

`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the other seven units are
unchanged.

## RT-AbelianDualityAndLifting~1a/C01, RT-AbelianDualityAndLifting~1b/C02 (small correction) — applied

Both reviews are right. §3.7 uses AbelianSchemesAndArithmeticModuli §A1.10 in its route (§A2.11 applies it)
and directly in its Check "Closedness needs properness", but its needs did not list it.

- `*Needs:*` of §3.7, old: "…; AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.11, …)".
  New: "…; AbelianSchemesAndArithmeticModuli Layer A1 (its section §A1.10, on the isomorphism locus of a
  homomorphism); …Layer A2 (its section §A2.11, …)".
- Layer 3 Dependencies, old: "§3.7 uses … §A2.11". New: "§3.7 uses … §§A1.10 and A2.11".
- Supplier contract for §A1.10, old: "for §§2.4 (comparison) and 3.7". New: "for §3.7, and through
  §A2.11 for §2.4 (comparison)". The route of §2.4 (comparison) applies §A2.11 only, so its needs
  rightly stay without §A1.10.

## RT-AbelianDualityAndLifting~1a/C02 (small correction) — applied

The review is right. The route of §3.5 (b′) uses the general fact that `(F_X^n)^*c = pⁿ·c` for every scheme
`X` with `p = 0` and every line-bundle class `c`. No cited section and no pinned declaration states it for
schemes. Tau Ceti has only the ring case, `CommRing.Pic.mapRingHom_frobenius` in
`TauCeti/RingTheory/PicardGroup/Frobenius.lean`, for the one-fold Frobenius on `Pic R`.

The fact has an owner in open work. The pull request that adds RankGapsOnThickCrosses (#7685) also adds a
section to SchemeAndStackFoundations Layer 0, "Frobenius on line bundles, thickenings and fibres". Its
clause (a) gives a canonical `(F_X^e)^*L ≅ L^(⊗p^e)` for a scheme of characteristic `p`. That section is
§0.35 at the pull request's head and §0.34 in its board package.

Because the number differs between the two, the section is cited by its layer and title, as
CrystalsAndSyntomicWindowsPartVI and AbelianDualityOnTori cite contested SchemeAndStackFoundations ids.
RankGapsOnThickCrosses comes earlier in the merge order (entry 174, against 552 for this roadmap).

- Route, old: "…which is `pⁿ·P`, the absolute Frobenius raising the transition functions…". New: it states
  the fact, cites "(a) of the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles,
  thickenings and fibres", and names the Tau Ceti affine case.
- Also changed: the needs of §3.5, the Layer 3 Dependencies, one clause of the scope, and the
  SchemeAndStackFoundations and Tau Ceti supplier contracts.

Pattern: no other place in the README or the units uses the action of Frobenius on line bundles. The
provenance paragraph only records the formal library's step.

## RT-AbelianDualityAndLifting~1b/C01 (small correction) — applied

The review is right. GroupSchemesOverABase §4.10 on main states `etale_zsmul_id`: for `G` smooth over a field
`k`, connected or not, and `(n : k) ≠ 0`, `[n]` is étale. Its Lean form is
`TauCetiRoadmap.GroupSchemesOverABase.etale_zsmul_id` in that roadmap's `Suggested.lean`. This is the case
`S = Spec k` of the unit §5.6, whose general statement main does not have, so the addition stays.

- Unit §5.6, new sentence: "For `S` the spectrum of a field this is `etale_zsmul_id` of 4.10."
- §2.3 route, old: "…for abelian schemes … §A3.2 (1), over a field JacobianChallenge §E.7…". New: "over a
  field, for every smooth commutative group, connected or not, it is `etale_zsmul_id` of
  GroupSchemesOverABase §4.10; … for abelian varieties over a field JacobianChallenge §E.7…".
- GroupSchemesOverABase contract: one entry added for §4.10, as the case of a field of §5.6.

## RT-AbelianDualityAndLifting~1b/C03 (small correction) — applied

The review is right. `exists_dual` asserts `IsBiadditive P`. Neither (existence), (dim) nor (universal) gives
that; the biadditivity part of (pair) does, since a dual pair has a biadditive class (§1.1 (b)).

- §2.4, old: "Combined with (existence), (dim) and (universal)". New: "Combined with (existence), (pair) for
  the biadditivity of the class, (dim) and (universal)".
- `Suggested.lean`, two docstrings: the module docstring's label and the declaration's docstring. Old:
  "(existence), (dim), (universal)". New: "(existence), (pair), (dim), (universal)", and the declaration's
  docstring adds "the biadditivity coming from (pair)".

## RT-AbelianDualityAndLifting~1a/N01, RT-AbelianDualityAndLifting~1b/N02 (format note) — applied

Both notes are right: the seven status paragraphs (§§1.1, 1.2, 2.3, 2.4, 3.5, 3.6 and 3.7) all read T1.

The definition of T2 is part of the filed "Statuses" paragraph, so it stays. The Conventions now say so,
with one new sentence after it: "Every section of this part has status T1; none has status T2." This is
the first option of both notes.

## RT-AbelianDualityAndLifting~1a/N02 (format note) — applied

The review is right. In the last Check of §2.4, the letter `P` was introduced as the transported class and
then used for the untransported one.

Old: "For `A = D = E` and `P` the Poincaré class transported by `[2]`, `(1 × [2])^*P = 2P` is…; the class `P`
itself is…".

New: "For `A = D = E` and `P` the Poincaré class under the positive self-duality, the Poincaré class
transported by `[2]`, `(1 × [2])^*P = 2P`, is biadditive but not universal: `P` is `(1 × g)^*(2P)` only for `g`
with `[2] ∘ g = 1`…".

Pattern: the §3.7 Checks bind `P` anew in each clause ("for `P` the Poincaré class itself"), so they are not
ambiguous, and the §1.1 Check already uses the self-duality wording.

## RT-AbelianDualityAndLifting~1b/N01 (format note) — disputed

The note asks for the plain form `AbelianSchemesAndArithmeticModuli §A2.11` on the `*Needs:*` lines too.
At this stage that form is refused. The worker's section check reads a needs line against the supplier as
it is on main, where the units of this package do not exist yet. Each plain id there is UNRESOLVED, which
blocks.

The layer form, "AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.11, on the duality locus)",
carries the exact id inside it and resolves. The Dependencies paragraphs, the body and the contracts give
the plain id.

Negative control: a scratch copy of the README whose §3.7 needs line ends with
"AbelianSchemesAndArithmeticModuli §A2.11." gives

    UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLifting/README.md:846: AbelianSchemesAndArithmeticModuli §A2.11: not in the README
    sections: 1 finding(s) against de949094e7db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The roadmap as submitted gives 0 findings (below). Once the units are on main, the port can switch the
needs lines to the plain form.

## The question for the author (`~1a`)

`~1a` asks whether §A2.12 could give the number of the definition of a biextension in SGA 7 I, Exposé VII,
instead of the whole Exposé. `sources.toml` records SGA7VII as uncertified (paywalled) and settled, to be
cited by its locator. No legal copy was read, and nothing is cited from memory, so the Exposé-level
locator stays. Nothing changed.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.5 (b′) route: `(F_X^n)^*c = pⁿ·c` | `n = 0`; `X = ℙ¹` over `𝔽₂`, `c = O(1)`, `n = 1`; `E` over `𝔽_p`, `c = O([a] − [0])` with `a ∈ E(𝔽_p)`; `X = Spec 𝔽_p`; the wrong variant `p⁻ⁿ·c` | `n = 0`: `F^0 = id`, `c = 1·c`. `ℙ¹`: `F^*O(1) = O(2)`, degree `2 = 2·1`. `E`: `F` is purely inseparable of degree `p` and fixes `a`, so `F^*[a] = p[a]` and `F^*c = O(p[a] − p[0]) = p·c`. `Spec 𝔽_p`: `Pic = 0`, `0 = 0`. Variant: degree `1/2` on `ℙ¹`, not an integer | true; the variant is excluded | named and cited (C02) |
| §3.5 (b′), recomputed with the named fact | `A = D = E` with the Poincaré class `P`, `n = 1` | left `(1 × [p])^*P = p·P` by biadditivity; right `F_(E×E)^*P = p·P` by the fact (Tau Ceti `iterateFrobenius_pullback` splits the Frobenius of the product) | equal | none |
| `exists_dual` with (pair) | `A = Spec k`; `A = E` | `Spec k`: `P = 0`, both biadditivity identities `1 = 1·1`. `E`: Poincaré class, `P(x + x′, y) = P(x, y) + P(x′, y)` by the theorem of the square, and likewise in `y`. (existence) alone gives a representing pair; (pair) gives the biadditive conjunct | every conjunct has its clause | sentence, docstrings (C03) |
| §2.4 Check, universality versus isogeny | `A = D = E`, `P` the Poincaré class under the positive self-duality | `2P = (1 × [2])^*P` is biadditive, being a pullback along `1 × [2]`. `(1 × g)^*(2P) = (1 × [2]∘g)^*P = P` forces `[2] ∘ g = 1` by uniqueness for `P`. `deg [2] · deg g = 4·deg g ≠ 1`, so no `g` | true, now unambiguous | wording (N02) |
| §2.3 (étale multiplication), field case `etale_zsmul_id` | constant `ℤ/2` over `ℚ`, `n = 2`; `𝔾_a` over `𝔽_p`, `n = p`; `E` over `ℚ`, `n = 2` | `ℤ/2`: `[2]` maps both points to `0`, étale and not surjective, as in the unit's Check. `𝔾_a`: `(p : 𝔽_p) = 0`, hypothesis fails, `[p] = 0` not étale. `E`: étale of degree `4`, agreeing with JacobianChallenge §E.7 (`g = 1 > 0`, `2 ≠ 0`). Over `Spec k`, invertibility in `Γ = k` is `(n : k) ≠ 0`, the hypothesis `hn` of the Lean form | the cited theorem is the field case of §5.6 | route, contract, unit (C01) |
| §3.7, the needs of §A1.10 | `x ↦ px` on `𝔾_a` over `ℤ_(p)`; `E` over `ℤ_(p)` with `P` transported by `[p]` | `𝔾_a`: an isomorphism on the generic fibre (`p` invertible in `ℚ`) and `0` on the special fibre, so the locus is open and not closed, outside the abelian-scheme hypothesis of §A1.10. `E`: classifying map `[p]`, degree `p²` on both fibres, locus `∅`, closed | the Check and route use §A1.10 at its hypotheses | needs, Dependencies (C01/C02) |
| ASAM contract for §A1.10 | §2.4 (comparison) on a dual pair | the classifying map `D → A^∨` is an isomorphism on every fibre, so the locus of §A2.11 is `S`, and §A2.11 gives an isomorphism over `S`; §A1.10 enters only through §A2.11 | the contract now agrees with the needs of §2.4 | wording |
| Conventions, "every section T1" | the seven status paragraphs | §1.1 T1; §1.2 T1; §2.3 T1; §2.4 T1; §3.5 (a)–(d), (b′), (c′) T1; §3.6 (a)–(e) T1; §3.7 (a), (b) T1. T2 appears only in its definition and in the new sentence | true | sentence (N01) |

## Supplier citations

Rows for every `*Needs:*` item citing another roadmap in the sections whose text changed (§§2.3, 2.4, 3.5,
3.7 and the unit §5.6). Each id was checked against its heading:

- on main;
- at the head of #8589 for DivisorClassesOnSurfacesOverFiniteFieldsPartII;
- at the head of #8015 for DivisorClassesOnSurfacesOverFiniteFields;
- at the head of #7685 for the SchemeAndStackFoundations section on Frobenius on line bundles.

The content of the unchanged citations is as both reviews found it at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | yes, main | yes | isogenies over a base; multiplication maps; degree; images |
| 2.3 | GroupSchemesOverABase §4.9 | yes, main | yes | `exists_flat_closedImmersion_factorization` |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | Layer 5 on main (last unit 5.5); §5.6 is this package's unit | yes | étaleness of `[n]` over any base; the field case §4.10 is named in the route, not needed |
| 2.3 | ModularCurves §§0.2 and 0.10 | yes, main | yes | killed by the rank; fppf quotients |
| 2.3 | JacobianChallenge §E.7 | yes, main | yes | `[n]` on abelian varieties over a field |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | yes, #8589 | yes | representing predicate; representability; tangent space; splitting (b) |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, #8015 | yes | duality predicate of the statement file |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | yes, main | yes | as listed in the contract |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | Layer A2 on main; §A2.11 is this package's unit | yes | duality locus, for (comparison) |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | yes, main | yes | cube; projectivity; dual; polarisations |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | yes, main | yes | (Rig); duals; dual isogenies; degrees |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | Layer A3 on main; §A3.14 is this package's unit | yes | trivial pullback along an isogeny |
| 3.5 | ShimuraCompactifications §6.18 | yes, main | yes | `F`, `V` at level `p` |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | Layer 6 on main; §6.19 is this package's unit | yes | iterated `F_n`, `V_n` |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes, main | yes | `V_A = (F_(A^∨))^∨` |
| 3.5 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | Layer 0 on main; the section is §0.35 at the head of #7685 (RankGapsOnThickCrosses), not on main | yes: (a) `(F_X^e)^*L ≅ L^(⊗p^e)` canonically, for every scheme of characteristic `p` | new citation (C02); cited by layer and title |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes, #8589 | yes | (c) (v), duality preserved by field extension |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A1 (§A1.10) | Layer A1 on main (last unit A1.9); §A1.10 is this package's unit | yes: the isomorphism locus is open and closed, with the homomorphism an isomorphism over it | new citation (C01/C02) |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | as above | yes | duality locus |
| §5.6 | SchemeAndStackFoundations §§3.8 and 4.1 | yes, main | yes | `invariant_differentials`; `smooth_lifting_torsor`, `etale_iff_formallyEtale` |

## Checks

**Elaboration.** `lake env lean packages/AbelianDualityAndLifting/Suggested.lean`, run from the content
checkout, exits 0. Its output is eight warnings `declaration uses 'sorry'` (lines 98, 118, 125, 136, 148,
165, 184, 207) and nothing else.

**Signatures.** A scratch copy with `#check @name` for all 13 declarations was elaborated. All 13 elaborated
types are identical, after normalising whitespace, to the worker's `signatures.md`. Only two docstrings
changed, and every README statement of these declarations is unchanged.

**Dependency check**, output:

    depcheck: 161 roadmaps, 1042 edges, 0 problem(s)

**Section check**, output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against de949094e7db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Package checks.** The worker's additions check (`additions.package_problems`, run on the package with the
accepted plan) reports `0 problem(s)`; the edited unit §5.6 still applies at the end of
GroupSchemesOverABase Layer 5.

The README scans are all clean: process residue, LaTeX, TeX residue, pull-request numbers, private paths,
layer ids and target ids. So are the residue scans of the eight units and the Lean scans of
`Suggested.lean`: residue, `set_option`, sorry'd data, sorry'd examples, length.

**Gate failures.** None were listed with this job.

## For the maintainer

- §3.5 now cites a SchemeAndStackFoundations section that only the open pull request adding
  RankGapsOnThickCrosses (#7685) defines: "Frobenius on line bundles, thickenings and fibres", in Layer 0,
  §0.35 at that head. That pull request should merge first; it is earlier in the merge order.
  - The description of this roadmap's pull request should name it as the revision that section comes from.
  - Should that section move or change its title before merging, the citation in §3.5, the Layer 3
    Dependencies, the scope and the SchemeAndStackFoundations contract follows it.
- No id or Lean name of this roadmap changed, so the sibling designs that cite §§1.1, 1.2, 2.3, 2.4 and 3.5
  are unaffected.
- The unit §5.6 now names GroupSchemesOverABase's own `etale_zsmul_id` of 4.10. That name is declared in
  the supplier's `Suggested.lean` on main, so the added sentence needs no Lean change there.
- Ownership against open pull requests was checked through the sibling checkouts listed with the brief:
  - the Frobenius fact (`F^*L ≅ L^{⊗p^e}`) by object, in main and in every open SchemeAndStackFoundations
    head, where only #7685 has it;
  - `roadmaps grep` for the section's title, which also finds RankGapsOnThickCrossesPartII and
    TwistedBundlesAndHermitianPencilsPartIV citing it in the same layer-and-title form;
  - the board packages' additions, by grep.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Statuses (preamble) | Conventions, *Statuses* | same: the definitions of T1 and T2 are kept as filed; one sentence records that every section is T1 (`~1a/N01`, `~1b/N02`) |
| §3 | §2.3 | same: the statements and the needs are unchanged; the route names the field case GroupSchemesOverABase §4.10 (`~1b/C01`) |
| §1, Addition 6 (GroupSchemesOverABase Layer 5) | unit `additions/multiplication-etale-over-base.md` (GroupSchemesOverABase §5.6) | same: statement and hypotheses unchanged; one sentence names the field case 4.10 |
| §4 | §2.4 | same: the clauses are unchanged; the sentence assembling `exists_dual` names (pair) (`~1b/C03`) and one Check is reworded (`~1a/N02`) |
| §5 | §3.5 | same: the statements are unchanged; the route of (b′) names and cites the action of Frobenius on line bundles, and the needs gain that section (`~1a/C02`) |
| §7 | §3.7 | same: the statements are unchanged; the needs gain AbelianSchemesAndArithmeticModuli §A1.10 (`~1a/C01`, `~1b/C02`) |

## Beyond the filed text

- The citation of the SchemeAndStackFoundations Layer 0 section on Frobenius on line bundles,
  thickenings and fibres, with Tau Ceti's `CommRing.Pic.mapRingHom_frobenius` as its affine case (§3.5,
  scope, contracts).
- The mention of GroupSchemesOverABase §4.10 (`etale_zsmul_id`) in §2.3, its contract and the unit §5.6.
- The sentence on statuses in the Conventions.

No new source was cited and `sources.toml` is unchanged.

## Doubts about the filed text

None.
