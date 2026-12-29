# FIX-RT-AbelianDualityAndLiftingPartII~2

This round answers the two red-team passes of round 2, both on head `8c2fcf4`:
- RT-AbelianDualityAndLiftingPartII~2a: accepted, with one small correction (C01) and two format notes (N01, N02);
- RT-AbelianDualityAndLiftingPartII~2b: needs changes, with one finding (F01, P2), two small corrections (C01,
  C02) and one format note (N01).

Files changed:
- `README.md`;
- `additions.json` and a new unit `additions/polarized-limit-descent.md` (AbelianSchemesAndArithmeticModuli §A2.11);
- `sources.toml` (the Stacks entry only: new locators, `cited_for` 3.7, the Limits of Schemes chapter).

`Suggested.lean`, `metadata.toml`, `design/plan.json` and the other seven units are unchanged.

## RT-AbelianDualityAndLiftingPartII~2b/F01 (P2) — applied differently

Changed: 3.7's route gains step (3), "Reduction to a Noetherian pair" (old (3)–(5) become (4)–(6)). It passes to
the subrings `R_α` of finite type over `ℤ[1/d_g]`, descends `(G, λ)` to `S_α = R_α/(I ∩ R_α)` by a new supplier
section AbelianSchemesAndArithmeticModuli §A2.11, lifts over the Noetherian henselization `R_α^h`, and base
changes along `R_α^h → R`. PELModuli §M1.7 is now cited; a non-Noetherian Check is added.

**The finding holds.** PELModuli §M1.7 defines `M_H` over "locally noetherian `S₀`-schemes"; §M1.2 (PEL
triples) and §M2.4 (Isom schemes) are stated over a locally noetherian base too. So the old step (3) took a
point of `A_(g,D,1)` over a possibly non-Noetherian `Spec S`, where the stack is not defined.

**Why differently.**
- The suggested step (ii) applies SchemeAndStackFoundations §1.31 to a 1-morphism `Spec R → A_(g,D,1)` with `R`
  not Noetherian. That is the same gap.
- The repair reduces instead to the henselization of a finitely generated pair, where every test scheme is
  Noetherian. Tau Ceti has what this needs: `TauCeti.Henselization.isNoetherianRing`, `henselian`,
  `quotient_pow_bijective`, `existsUnique_lift`.
- The suggested step (i) cites SchemeAndStackFoundations §0.9 alone. §0.9 descends finitely presented schemes and
  morphisms, and smoothness and properness. It does not descend geometric connectedness of fibres, nor the
  polarisation condition, which is fibrewise ampleness. No roadmap on main or at an open head states that
  descent (searched by object). §A2.11 states it in Layer A2. Its route uses SchemeAndStackFoundations §0.9 and
  Stacks Lemmas 05F4, 055F, 055I, 0D2S, 01Z6, 07RP, 07RR, 0B8W and 09MT, each read in the Limits of Schemes and
  More on Morphisms chapters.
- Step (iii) is not needed: the 2-isomorphism over `S` is the base change of the one over `S_α`.

Pattern: 3.8, 3.9 and the two Lean theorems reach 3.7 with `R` arbitrary. They need no edit, since the route now
covers that case. No other section evaluates a moduli stack.

## RT-AbelianDualityAndLiftingPartII~2a/C01 (small correction) — applied

Check (d) of 2.4: "for `p = char k ≠ 3`" → "for a prime `p = char k ≠ 3`" (rewrapped). Pattern: the Check of (c2)
also uses `p = char k`, but `E[gcd(p, p + 1)] = E[1] = 0` also holds at `p = 0`, so it is unchanged. No other
Check sets `p = char k`.

## RT-AbelianDualityAndLiftingPartII~2b/C01 (small correction) — applied

Check of 1.2 on the linearity clause: after "restricting to `ψ(t) = tᵖ − at` on the kernel" add "where Frobenius
acts on the line `H¹(C, O_C)` by `a ∈ 𝔽_p`". A parenthesis adds that for another `a` the pushout `Fr(c) − a·c` is
not `0`, so no such `h` exists. This is the convention of AbelianSchemesAndArithmeticModuli §A4.2's last Check.

## RT-AbelianDualityAndLiftingPartII~2b/C02 (small correction) — applied

Layer 2 Example. Old: "full when `p ≠ 3` ((d2) with `L = O(3·0)`)". New: "full for every `p`: the Euler sequence
gives `H¹(E, L)³ → H¹(E, i^*T_ℙ) → H²(E, O) = 0` with `L = O(3·0)` and `H¹(E, L) = 0`, so `H¹(E, i^*T_ℙ) = 0`;
for `p ≠ 3` this is also (d2)."

## RT-AbelianDualityAndLiftingPartII~2a/N01, RT-AbelianDualityAndLiftingPartII~2b/N01 (format note) — not actionable in this package: the renumbering falls to whichever change merges second, at its port

Both notes ask for no edit. This round adds one more shared id. The new §A2.11 is the next free id of Layer A2 on
main, and the worker's check requires it. The open pull request that adds AbelianDualityAndLifting also adds an
§A2.11 ("The duality locus") and an §A2.12 to AbelianSchemesAndArithmeticModuli.

## RT-AbelianDualityAndLiftingPartII~2a/N02 (format note) — applied

3.5(a) gains: "`Suggested.lean` states the definition for an abelian scheme over any base scheme, the case that
3.8 and 3.9 use, its fibres being base changes of Tau Ceti's `AbelianScheme`." This matches the elaborated
binder `(G : AbelianScheme S)` of `SeparatesTorsionOnFibres` in the worker's signatures.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.7 step (3), reduction | `R` the `5`-adic completion of `ℤ_5[x₁, x₂, …]`, `I = 5R`, `E : y² = x³ + x`, `λ` principal | `g = 1`, `D = (1)`, `d_g = 1`; `R_α = ℤ[1/2]`, `I_α = 5ℤ[1/2]`, `S_α = 𝔽_5`; `Δ = −64` is a unit in `ℤ[1/2]`, so `E` is defined over `R_α^h`; both maps `R_α^h → S` factor through `R_α^h/5 = 𝔽_5` | lift over `R` exists although `R` and `S` are not Noetherian | Check added |
| 3.7 step (3), `R = 0` | zero ring | every subring is `0`, `S_α = 0`, `Spec S_α = ∅` | vacuous, holds | none |
| 3.7 step (3), `g = 0` | `G = Spec S` | descends to `Spec S_α`; lift `Spec R_α^h`, base change `Spec R` | holds | none |
| 3.7 step (3), invertibility of `d` | `D = (2 | 4)`; `R_α` without `1/d_g` | `d = 8`, `d_g = 4`, primes of `d` = primes of `d_g` = `{2}`; without `1/d_g`, `S_α` may have points of residue characteristic `2`, where `ker λ_α` is not étale | `ℤ[1/d_g]` as the base of the `R_α` is needed | none (already in the text) |
| 3.7 step (3), agreement of the two maps | general | both are `R_α`-algebra maps killing `I_α R_α^h`; `R_α/I_α → R_α^h/I_α R_α^h` is bijective (`quotient_pow_bijective`, `n = 1`) | they agree | none |
| §A2.11 (1) | system `k × k → k → k → ⋯`, `A_0 = E ⊔ (E × ℤ/2)` | geometric components: `1` at the first point, `2` at the second; the image of `Spec k` lies in the first; at `β = 1` everything is in it | index must be enlarged; holds at `β = 1` | Check in the unit |
| §A2.11 (3) | same system, `λ_0 = λ ⊔ (−λ)` | `φ_M = (deg M)·λ`, so `−λ = φ_(O(−0))` with degree `−1`, not ample; `λ_1 = λ` principal | `λ_0` is not a polarization, `λ_1` is | Check in the unit |
| §A2.11 (3), representative ampleness | `E`, `L′ = O(0)`, `L = O(P)` | `L ⊗ L′^(−1) = O(P − 0) = φ_(L′)(−P)` and `t_(−P)^*O(0) = O(P)` | a representative is a translate of an ample one, so it is ample | none |
| §A2.11 (4) | `S_0 = k × k`, `A_0 = E ⊔ (E × E)`, first projection | dimensions `1`, `2`; image in the first point; `g = 1` at `β = 1` | holds | none |
| §A2.11, zero colimit | `S = 0` | `1 = 0` in some `S_α`, so `Spec S_α = ∅` | vacuous | none |
| 2.4 Check (d), prime `p ≠ 3` | `p = 2`; `char k = 0`, `p = 0` | `E[3][2] = E[gcd(3, 2)] = 0`; `p = 0`: `K(L)[0] = E[3] ≠ 0`, now excluded | holds | a/C01 |
| Layer 2 Example | `p = 3`; `p = 5` | `χ(i^*T_ℙ) = 9`, `h¹(L) = h⁰(L^(−1)) = 0`, `H²(E, O) = 0`, so `H¹(i^*T_ℙ) = 0` and the map onto `0` is onto | full for every `p` | b/C02 |
| 1.2 Check, Frobenius scalar | `C` ordinary; `C` supersingular; `a′ ≠ a` | supersingular: `a = 0`, `ψ = tᵖ`; ordinary: `a` is the Hasse invariant `≠ 0`; `ψ_*c = Fr(c) − a·c = 0`, while `(a − a′)c ≠ 0` because `c ≠ 0` | `h` exists exactly for `a` | b/C01 |
| 3.5(a), Lean carrier | elaborated type | `SeparatesTorsionOnFibres {S} (G : AbelianScheme S) (P) (p : ℕ)` | the clause matches | a/N02 |

## Supplier citations of the changed sections

Main is `0497947` in the worker's checkout; the tool reads main at `c622521`, where the Layer A2 of
AbelianSchemesAndArithmeticModuli still ends at §A2.10. AbelianDualityAndLifting is read at its open head,
DivisorClassesOnSurfacesOverFiniteFields at `a9f7fc6`, and its Part II at `b7db0ce`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | yes, main | yes | §A4.2's last Check sets `a` as the scalar of Frobenius on `H¹(C, O_C)` (b/C01) |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes, open head | yes | unchanged citations |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, open head | yes | unchanged |
| 1.2 | JacobianChallenge §C.2 | yes, main | yes | unchanged |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9, 2.10 and the added §1.35 | yes, main; §1.35 is a unit of this package | yes | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6, A4.4 and the added §A1.10 | yes; §A1.10 is a unit | yes | unchanged |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes, open head | yes | unchanged |
| 2.4 | SchemeAndStackFoundations, the added §§4.27, 4.28 and 5.14 | units of this package | yes | the Example uses the Euler sequence of §5.14(a) |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes, open head | yes | unchanged |
| 3.5 | AdicSpacesPartIV, the added §F1.19 | unit | yes | unchanged |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | unchanged |
| 3.5 | JacobianChallenge §C.2 | yes, main | yes | unchanged |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology, the added §RD.3.56 | unit | yes | unchanged |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | yes, main | yes | unchanged |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6 and A3.6 | yes, main | yes | §A2.5 gives the degree (rank `d(s)²`) and base change; §A2.6 gives local representatives |
| 3.7 | AbelianSchemesAndArithmeticModuli, the added §A2.11 | unit of this package | yes | (1)–(4) give `(G_α, λ_α)` with constant `g`, `d` |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, open head | yes | defines a projective morphism |
| 3.7 | PELModuli §§M1.5, M1.7, M2.4, M2.8 and M5.2 | yes, main | yes, over locally Noetherian test schemes, which after step (3) is the only case used | §M1.7: the moduli problem on locally noetherian schemes; §M5.2: `A_(g,D,n)`, `n = 1` and `g = 0` included |
| 3.7 | SchemeAndStackFoundations §§0.14 and 1.31 | yes, main | yes | §1.31 for an arbitrary henselian pair, here Noetherian |
| AbelianSchemesAndArithmeticModuli A2.11 | SchemeAndStackFoundations §0.9 | yes, main | yes, for finitely presented schemes, morphisms, smoothness and properness | the other properties come from the Stacks lemmas the unit cites, listed under References |

## Checks

- Lean: `lake env lean packages/AbelianDualityAndLiftingPartII/Suggested.lean` from the content checkout. Exit
  `0`, with three warnings `declaration uses 'sorry'` (lines 108, 122 and 142) and nothing else. `Suggested.lean`
  is unchanged this round, so its seven elaborated types are those of the worker's signatures file; I compared
  them again with the README statements (the 3.5(a) clause above) and no binder is lost.
- Dependency check:

      depcheck: 168 roadmaps, 1155 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 49522a4); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
      sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Additions: the worker's `additions.package_problems` on the package against the content checkout gives
  `0 problems`; the eight units apply at the ends of their layers.
- Citations (`roadmaps resolve`): the same two leads as before (SchemeAndStackFoundations §1.35 and
  PadicDifferentialEquationsAndRigidCohomology §RD.3.56, units of this package); no Lean name found nowhere.
- The *Needs:* line of 3.7 cites the new section by layer and title ("AbelianSchemesAndArithmeticModuli Layer A2
  (its section on polarized abelian schemes over directed colimits of rings)"), as for the other units. The route,
  the Status, the Layer 3 Dependencies, the scope and the supplier contracts carry §A2.11.

## Notes for the maintainer

- New supplier addition: AbelianSchemesAndArithmeticModuli §A2.11 (*polarizedLimitDescent*), at the end of
  Layer A2, after §A2.10. It has no Lean declaration: that roadmap's `Suggested.lean` gives Layer A2 no signatures,
  as polarizations are absent at the pins. The open pull request that adds AbelianDualityAndLifting also adds an
  §A2.11 and an §A2.12 to that layer. Whichever merges second renumbers its unit and its citations: here the route,
  Status and Needs of 3.7, the Layer 3 Dependencies, the scope, the supplier contracts and References.
- Ownership: no roadmap on main or at the 170 open heads states descent of abelian schemes or polarizations along
  directed colimits of rings. AbelianSchemesAndArithmeticModuli §A6.18 and PELModuli §M2.8 use such descent inside
  their routes without stating it. Board packages were searched by phrase only.
- `sources.toml`: the service fetched the Stacks Limits of Schemes chapter without `--manifest`. I added its URL
  and hash to the Stacks entry by hand, next to the Descent and Quot chapters there, and extended its locator.
  The key is unchanged.
- No name that other roadmaps cite changed.

## Beyond the filed text

- 3.7 (not filed) gains step (3) of its route, a Check on a non-Noetherian pair, and the citations of PELModuli
  §M1.7 and the four Tau Ceti henselization declarations.
- Supplier addition AbelianSchemesAndArithmeticModuli §A2.11, with the Stacks locators it uses (References).
- Three reworded Checks or Examples (1.2, 2.4, Layer 2) and one clause in 3.5(a), described above.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 (universal vector extensions) | Checks of 1.2 | same; only a Check (the roadmap's own) is reworded (b/C01) |
| §4 (the lifting criterion, separation, direction lemma) | Checks of 2.4 and the Layer 2 Example | same; a Check and the Example (the roadmap's own) are reworded (a/C01, b/C02) |
| §5 (a), separation on the fibres | 3.5(a) | same; one sentence on the Lean carrier is added (a/N02) |

No other filed section was touched. 3.7 is not a filed section.
