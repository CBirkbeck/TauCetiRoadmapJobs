# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~8

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~7
(at 808174c). The review has two findings, F01 (P2) and F02 (P2); its adversarial table and summary
call them R01 and R02. It lists no small corrections and no format notes. Both findings were checked
against the cited sources and the supplier on main. Both hold, and both are applied.

Files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml` (the AK22 `locator` and
  `cited_for` only)

No section was added, removed or renumbered. No supplier addition was made, and nothing was fetched:
every locator was checked against the cached extractions. The plan still has 39 targets, now with
146 tests (one added, one restated). The design stage has no `Suggested.lean`, so no Lean was
elaborated and no `#check` comparison of binders was possible.

## F01 (P2) — applied

Old → new. Convention 3: "CHLS07 normalizes them to `1`" → "CHLS07 fixes only the value on the
unit ball". §1.2 Check: "normalized as in CHLS07 §2.1, with `c(B(1)) = 1`, … after multiplication by
`π`" → the conversion also needs `c(Z(1)) = 1`. The negative control `d/π` (from §1.4) is
CHLS07-normalized, with values `(1, 2)`, giving `(π, 2π)`.

Evidence. CHLS07 §2.1, printed p. 5 (CHLS07 lines 171–180): the axioms are monotonicity, conformality
and nontriviality (`0 < c(B)`, `c(Z) < ∞`), and "normalized" means `c(B) = 1` alone. The roadmap's
§1.4 Check builds `d`: `c_Z` on bounded sets and `2c_Z` on unbounded ones. It is monotone under
relative embeddings and conformal, with `d(B(1)) = π` and `d(Z(1)) = 2π` (given the cited
normalization of `c_Z`). On CHLS07's category `Op^{2n}`, whose morphisms are restrictions of global
symplectomorphisms (CHLS07 §2.1, lines 181–186), `d/π` is monotone and conformal, with values `1`
and `2`, which are positive and finite. So it is normalized in CHLS07's sense. Multiplying by `π`
gives `(π, 2π)`, not `(π, π)`.

CHLS07 writes `ω₀ = Σ dy_j ∧ dx_j`, the opposite sign. That does not affect the example: a map
preserves `ω` exactly when it preserves `−ω`, and complex conjugation carries `(B, −ω₀)` and
`(Z, −ω₀)` onto `(B, ω₀)` and `(Z, ω₀)`.

The §1.4 Check is kept unchanged as the negative control, as the review asks.

Pattern. Every other mention of CHLS07's normalization was checked:
- §1.3: "CHLS07's Gromov radius of `M`, normalized by `c(B(1)) = 1`, is `w(M)/π`." This is true and
  describes CHLS07 correctly. For that capacity, CHLS07's nonsqueezing statement on printed p. 5
  (lines 204–205) gives `c_B(Z) = 1`, so `π c_B = w` is normalized here.
- §1.4 and §1.5 cite CHLS07 only for the definitions.
- §2.5's `c_k(B(r)) = ⌈k/n⌉ πr²`, "matching CHLS07 §2.3.1", concerns values, not normalization.

None of these needs a change. In `plan.json`, the §1.2 test `CHLS_normalization` is restated the
same way.

## F02 (P2) — applied

Old → new. §2.2's unsupplied "filtered symplectic homology … below `a`" becomes `SH^{<a}_*(W; 𝔽₂)`:
the direct limit, over DGFloer §7.5's slope system, of the homology of DGFloer §7.4's `FC^{<a}(H)`.
The structure maps come from inclusions, and `SH^{<ε}` is §7.5's zero-energy part. The Needs line,
Dependencies, contracts and scope list cite DGFloer §§7.4–7.5.

Evidence that the supplier states every ingredient. These were read at main in
`TauCetiRoadmap/DGFloer/README.md`:
- §7.4 (lines 1862–1913) defines the subcomplex `FC^{<b}(H)` "spanned by the orbits of action `< b`".
  Its action estimate sends `FC^{<b}(H₋)` into `FC^{<b+c}(H₊)`, "with `c = 0` when `∂_s H_s ≥ 0`
  everywhere".
- §7.5 (lines 1915–1945) defines `SH_*(W)` of a Liouville domain as a direct limit over slopes, with
  classical local coefficients. It defines the zero-energy window `(−ε, ε)` and the positive window
  `(ε, ∞)`, for `ε` below every Reeb period, and proves `SH^{=0}_*(W; L) ≅ H_{*+n}(W, ∂W; i_W^*L)` and
  the tautological exact sequence.

From these, the finite-action groups are direct limits of stated groups along stated maps. The
slope system's continuation maps run along nondecreasing homotopies, so they preserve `FC^{<a}`. The
inclusions `FC^{<a} ⊂ FC^{<b}` commute with those maps, since each continuation map on `FC^{<a}` is
the restriction of the one on `FC^{<b}`. The tautological sequence of §7.5 divides the generators
between the windows `(−ε, ε)` and `(ε, ∞)`, so `SH^{<ε}` is the zero-energy part.

No interface is missing, so no supplier unit was added, as the review allows. To apply DGFloer's
Liouville-domain theory, the text says that the closure of a smooth star-shaped domain is a
Liouville domain, with Liouville field `½(z − p)` (Tau Ceti's `TauCeti.IsLiouvilleDomain`), and that
its Reeb periods are the actions of the closed characteristics.

The construction agrees with AK22. AK22 §11, printed p. 63 (AK22 lines 2749–2769), defines
`SH^{<a}(W)` as the direct limit, over Hamiltonians negative on `W` and ordered pointwise, of
`HF^{<a}(H)` along continuation maps. It defines `c_SH(W) = inf{a > ε : SH^{<ε}_n → SH^{<a}_n is
zero}`. The Introduction, printed p. 5, gives (3) the maps for `a ≤ b` and (4) `SH^{<ε}_* ≅
H_{*+n}(W, ∂W)`.

The degree check the review asks for is now a §2.2 Check:
- `SH^{<ε}_n(B(r)) = H_{2n}(B(r), ∂B(r); 𝔽₂) = 𝔽₂`, while `SH_*(W) = 0` for every smooth star-shaped
  `W` (AK22 §11; for the ball, DGFloer §7.5's Check `SH_*(D²ⁿ) = 0`).
- So `c_SH(W) < ∞`, and `c_SH(B(r)) = πr²` by the agreement.
- The unfiltered group, zero on all these domains, defines no level.

The plan record of §2.2 gains the prerequisites `roadmap:DGFloer §7.4`, `roadmap:DGFloer §7.5` and
`tauceti:TauCeti.IsLiouvilleDomain`, and the test `sh_ball_low_action`. Its DGFloer supplier record
gains §§7.4 and 7.5.

Ownership. A `roadmaps grep` for filtered symplectic homology, `SH^{<…}`, the SH capacity,
Floer–Hofer–Wysocki and Gutt–Hutchings, over the open heads and main, finds only DGFloer. Its one
other use is the spectral-invariant Check of §10.1 (line 3378). No other roadmap owns these groups.

Pattern. The one other construction from symplectic homology in the README is the first
Gutt–Hutchings capacity, from positive `S¹`-equivariant symplectic homology, in §2.5. It occurs only
in cited agreement statements (GH18 Theorem 1.1, GR24 Theorems 1.1–1.2). Nothing is defined from it,
and no Check computes with it. It is a comparison, not an input, so no supplier is needed and it is
unchanged. No other section uses filtered groups.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 CHLS07 conversion, restated | `c = w/π` (Gromov radius); `c = d/π`, `n = 2`; `n = 1` | `w/π`: `(1, 1)` by nonsqueezing, `π·` gives `(π, π)`, normalized; `d/π`: `(1, 2)`, `π·` gives `(π, 2π)`, not normalized; `n = 1`: `Z(1) = B²(1)` is bounded, so `d(Z(1)) = π` and the ball condition suffices there | the restated Check holds; the old one fails on `d/π` | Check, Convention 3 |
| `d/π` in CHLS07's axioms | morphisms of `Op^{2n}`; scaling `αU`; values on `B`, `Z` | monotone, since `d` is monotone under restrictions of symplectomorphisms; `d(αU) = α² d(U)`, since boundedness is preserved by scaling; `0 < 1` and `2 < ∞` | a CHLS07-normalized capacity | negative control |
| §2.2 low-action group | `W = B²(1)`, `n = 1`; `W = B⁴(1)`, `n = 2` | `H_{1+1}(D², S¹; 𝔽₂) = 𝔽₂` in degree 1; `H_{2+2}(B⁴, S³; 𝔽₂) = 𝔽₂` in degree 2; DGFloer §7.5's Check: `SH^{=0}_*(D²ⁿ)` is `ℤ` exactly in degree `n` | consistent with AK22 (4) | definition |
| §2.2 Liouville structure | `p = 0`, `n = 1`; gauge `f` of `W − p` | `ι_{z/2} ω₀ = ½⟨Jz, ·⟩ = ½(x dy − y dx) = λ₀`, `dλ₀ = dx ∧ dy`; `W̄ = {f ≤ 1}`, `df(½(z − p)) = ½ f = ½ > 0` on `∂W` | meets `TauCeti.IsLiouvilleDomain` | text |
| §2.2 continuation preserves `FC^{<a}` | DGFloer §7.4 identity with `∂_s H_s ≥ 0` | `𝒜_{H₊}(x₊) = 𝒜_{H₋}(x₋) − E(u) − ∫∫ ∂_s H_s ≤ 𝒜_{H₋}(x₋) < a` | the case `c = 0` | text |
| §2.2 structure maps | `a = b`; `a ≤ b ≤ c`; `b = ∞` | identity; inclusions compose; `FC^{<b}(H) = FC(H)` for `b` above the finitely many actions, so `SH = lim_b SH^{<b}` | functorial | text |
| §2.2 `ε` | `B(r)` | least Reeb period `πr²` (Hopf circles; DGFloer §7.5 gives `kπ` for `r = 1`); any `0 < ε < πr²` gives the same `SH^{<ε}` | well defined | none |
| §2.2 Check, `c_SH < ∞` | directed colimit of `𝔽₂`-spaces | an element is zero in the colimit iff zero at some stage; `SH_*(W) = 0` | finite | Check |
| §2.2 Check, ball value | `B̄(r)`, smooth convex | `c_SH(B(r)) = c_EHZ(B̄(r)) = πr²` (AK22 Corollary; §2.2's first Check) | consistent with the other Checks | Check |
| wrong variant: vanishing of unfiltered `SH` | `B(1)`, `B(2)`, `Ē(1, 2)` | `SH_* = 0` for all three, values `π`, `4π`, `1` | gives no number | Check states it |

## Checks

Dependency check:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 72 roadmaps, 267 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 0ba940ea1ff2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

Plan validation (`validate_plan`, `design_summary`): `[]`; "design of
SymplecticContactAndFloerTopologyDictionary: 10 layers, 39 targets, 146 tests, 5 gaps (5 for
suppliers)". `plan.json` parses as JSON and `sources.toml` as TOML.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | DGFloer §7.4 | main, line 1862 | yes | `FC^{<b}(H)` is a subcomplex; continuation sends `FC^{<b}(H₋)` into `FC^{<b}(H₊)` when `∂_s H_s ≥ 0` |
| 2.2 | DGFloer §7.5 | main, line 1915 | yes | `SH_*(W)` as a direct limit over slopes with local coefficients; zero-energy window `(−ε, ε)` and `SH^{=0}_* ≅ H_{*+n}(W, ∂W)`; tautological exact sequence |
| 2.2 | Tau Ceti `TauCeti.IsLiouvilleDomain` | pin, `TauCeti/Geometry/Symplectic/Liouville/Domain.lean:88` | yes | compact `W = {f ≤ c}` with `df(Z) > 0` on the level, `ι_Z ω = α`, `dα = ω` |

## For the maintainer

- No name that other roadmaps cite changed, and no section id changed.
- The §2.2 definition of `c_SH` now depends on DGFloer §§7.4–7.5. Both are on main, so the
  dependency check adds no upward edge.
- Source note. AK22 §11, printed p. 63 (line 2763), writes `SH^{<ε}_n(W) ≅ H_n(W, ∂W; ℤ₂)`. With
  the grading of the Introduction's (4), `SH^{<ε}_* ≅ H_{*+n}(W, ∂W)`, the group in degree `n` is
  `H_{2n}(W, ∂W)`, which is the one that equals `ℤ₂`; `H_n(W, ∂W) = 0` for `n ≥ 1`. The README follows
  (4).
- The review's question for the author (the splitting in §10.3, KPT26 §4.1) lists no finding, so
  nothing was changed for it.

## Beyond the filed text

- The explicit filtered groups `SH^{<a}_*(W)` of a smooth star-shaped domain, their structure maps
  and the low-action identification, read off DGFloer §§7.4–7.5 for the filed agreement with the
  symplectic homology capacity.
- The §2.2 Check on the ball (finite death level, and the unfiltered group as a wrong variant).
- The §1.2 negative control showing that CHLS07's ball normalization alone does not give the
  normalization used here.

## Filed text

| filed section | README | status |
|---|---|---|
| Ekeland–Hofer–Zehnder capacity (agreement with the Hofer–Zehnder, first Ekeland–Hofer and symplectic homology capacities on convex domains) | §2.2 | same. The agreement and its hypotheses are unchanged. The symplectic homology capacity it names is now defined explicitly through DGFloer §§7.4–7.5 (F02). The `c₁` clause stays in §2.5, as moved earlier |

F01 touches no filed section: Convention 3 and the §1.2 Checks state the roadmap's own normalization,
and no filed entry states it.
