# Report: FIX-DESIGN-FunctionFieldLeadingTermsPartII~2

Repair of the design of `FunctionFieldLeadingTermsPartII` after the review REV-DESIGN-FunctionFieldLeadingTermsPartII
(two findings, F01 and F02, and one small correction, C01; inside its tables the review calls the two
findings R01 and R02). Files changed: `packages/FunctionFieldLeadingTermsPartII/design/README.md` and
`packages/FunctionFieldLeadingTermsPartII/design/plan.json`. `sources.toml` is unchanged: no new source
is cited.

## F01 (P2) — applied

The finding is right. The last clause of the plan's `gaps` entry `nm-connected-neron-localization-open-curve`
said the map is "injective onto the classes trivial outside U". The image of `H¹(U, G)` is `L_U(A)`
(clause (a)), not the classes trivial outside `U`. The README's clause (d) was already right.

Old → new (plan `detail`, last clause): "for an abelian scheme over U the map is injective onto the classes
trivial outside U" → "for an abelian scheme over U the map is injective, and its restriction to the classes
trivial outside U is a bijection onto Sha", followed by the counterexample in one clause. The review's
counterexample is also added to the README's planned addition as a negative-control Check.

The counterexample, recomputed: `K = 𝔽_3(T)`, `U = 𝔾_m`, `E₀ : y² = x³ − x`. `(0, 0)` has order 2. It
spans `H ≅ ℤ/2`, which is `μ₂` because `−1 ∈ 𝔽_3`. `z² = T` is an étale `H`-torsor over `U`, since `T` is a
unit and `2` is invertible. Push it into `G = E₀ × U` to get `α ∈ H¹(U, G)`. At `T = 0` take
`K_0 = 𝔽_3((T))` and `O_0 = 𝔽_3[[T]]`. Then `H¹(K_0, H) = K_0^×/K_0^×2`, and the Kummer class of `T` has
valuation 1, so it is ramified. The kernel of `H¹(K_0, H) → H¹(K_0, E₀)` is `δ((E₀/H)(K_0))`. By
properness `(E₀/H)(K_0) = (E₀/H)(O_0)`, and the fibre of the finite étale `E₀ → E₀/H` over an
`O_0`-point is a torsor over `O_0`, so these classes are unramified. Hence `α` is nonzero at `0 ∉ U`. It
lies in `L_U(A)` and not in `Ш(A/K)`, which is `0` for the constant curve.

Other places with the same construction: README 3.10 (route and statement), the addition's clauses
(a)–(d) and its route, and the plan's `needs` line ("Ш the classes of L_U(A) trivial outside U"). All of
them already restrict correctly. Nothing else changed.

## F02 (P1) — applied

The finding is right. Every headline speaks of a family over the torus window, and the README sent that
carrier to `TransferToTheTorus §1.1`. On the board TransferToTheTorus has a triage and a filed text only
(`packages/TransferToTheTorus/target.md`, verdict `design`). It has no design job, no pull request (board
PR search: only the merged target #45523), and no line in either merge order (the local `ORDER.txt` and
the board's `origin/main` one). That section therefore did not exist anywhere an implementer could read
it.

Repair, following the review's second option ("plan a separate section with the actual data, record its
ownership and the planned addition, make the citations follow it"):

- **New section 1.26 *Families over the torus window*** at the end of Layer 1. Data:
  - projective abelian schemes `A`, `D` over `𝕋_p` with a biadditive `P` making `(A, D, P)` a dual pair
    (AbelianDualityAndLifting §1.1(b), with projectivity as in (a3), which is AbelianDualityOnTori's
    dual-pair convention and the formal library's);
  - abelian varieties `A_η`, `D_η` over `K`, with Néron models `N`, `M` over `ℙ¹_(𝔽_p)`
    (NeronModelsAndHeights §2.2(a), the line of §1.1(b));
  - cartesian arrows `A → N`, `D → M` along `j`.

  Statements proved: (a) the generic arrows `a_η`, `d_η` exist, are unique and are cartesian; (b)
  `A_η`, `D_η` are in duality by `P_η`. Both have T1 routes. Locator: OAI26lib
  `DualAbelianFamily.lean` (`Family`, `Family.aη`, `Family.dη`, `Family.aη_comp`, `Family.dη_comp`,
  `Family.Pη`, `Family.isDual`), read at commit 25d68c0. Four Checks:
  - the constant family;
  - the zero family;
  - `P = 0` is not a dual pair (the wrong variant the review warns of: an arbitrary tuple);
  - the Néron models must lie over the line.

  One sentence says families over a window of any base belong in TransferToTheTorus Layer 1, and that
  1.26 is their case for the torus window. One sentence says CrystalsAndSyntomicWindowsPartVII §1.1(g),
  (h) are defined on exactly these data: its design describes the same tuple.
- **Plan.**
  - New target `1.26` (`Family`), with prerequisites AbelianDualityAndLifting §1.1, NeronModelsAndHeights
    §§1.1 and 2.2, and `gap:family-over-the-torus-window`.
  - New `gaps` entry `family-over-the-torus-window`. Supplier `FunctionFieldLeadingTermsPartII`, section
    "Layer 1: Selmer conditions over the torus". Its detail says the notion belongs in TransferToTheTorus
    Layer 1. This follows the form of the board precedent `collar-mass` in ActivationOfProjectedProductsPartV.
  - Prerequisite `roadmap:TransferToTheTorus §1.1` → `target:1.26` in 1.1, 2.6, 2.7a and 3.9b.
  - TransferToTheTorus removed from `suppliers`. `validate_plan`: `[]`.
- **Citations follow 1.26.**
  - Needs lines and Dependencies of 1.1, 2.6, 2.7 and 3.9: `TransferToTheTorus §1.1` → `§1.26`.
  - Conventions ("Groups"; "Numbering").
  - Scope and ownership: 1.26 is now in the owned list, and the TransferToTheTorus entry is gone from
    "leaves to named roadmaps".
  - The `### From TauCetiRoadmap.TransferToTheTorus` contract is removed, since nothing is consumed from
    it now.
  - The AbelianDualityAndLifting contract gains clause (b), and the NeronModelsAndHeights contract
    names 1.26.
  - How to read the build: one clause.
- **Pattern.** 3.10, 4.16, 4.17 and 4.18 state results about the family (3.10 quantifies over families;
  4.16–4.18 use its `N` and `A` through Layer 4's standing hypothesis). Their Needs reached no source of
  the family, so `§1.26` is added to their Needs, their Dependencies and their plan prerequisites. The
  other family sections already reach 1.26 through 1.1 or 2.6.

**The availability check for the other suppliers** (the finding's last sentence) was made against the
board's `origin/main` at this run:

| supplier | state now | ids cited here, checked in that text |
|---|---|---|
| FunctionFieldLeadingTerms | design accepted (#48217 merged, `review.json` accepted), board ORDER line 562 | §5.17(a), (b); §5.18(a)–(d) |
| CrystalsAndSyntomicWindowsPartVI | design accepted, ORDER line 560 | §0.8(c); §1.1(a)–(k), opening paragraph (fibre sign) |
| AbelianDualityOnTori | design accepted, ORDER line 561 | §1.5(a)–(c); §2.6(b); §2.8(a), (c); §2.14; §3.9(a), (e); Conventions (projective dual pairs) |
| AbelianDualityOnToriPartII | design accepted, ORDER line 563 | §3.9; §3.12(b) |
| NeronModelsAndHeightsPartII | design accepted, ORDER line 555 | §3.3(b) |
| CrystalsAndSyntomicWindowsPartVII | design under review (board PR #48210, head 2ec52f7), not in ORDER | §1.1(a)–(h); §2.2(b), (c), (e), (f); §2.3(a)–(e); §3.5 (homonym note only); §3.9 |
| TransferToTheTorus | triage only | none: no longer cited as a supplier (1.26) |

Every cited section and clause exists in those texts with the subject this README uses. CrystalsAndSyntomicWindowsPartVII
must be accepted and placed before this roadmap. That placement is the intake's: with the board's
`origin/main` ORDER, the dependency check places this roadmap after AbelianDualityOnToriPartII (see Checks).

## Small corrections

C01, applied. In 1.5, the phrase "the limit of the units of `𝔽_(p^n)[u]/(u^m)`" now reads "the inverse limit over `m` of
the groups of `k_p`-points of the unit group schemes of `𝔽_(p^n)[u]/(u^m)` over `𝔽_(p^n)`". The `k_p`-points
at level `m` are `(k_p[u]/(u^m))^×`, and their limit is `k_p[[u]]^×`. The limit of the `𝔽_(p^n)`-points is
`𝔽_(p^n)[[u]]^×`, which for `p = 2`, `n = 1` misses the constant `α ∈ 𝔽_4 ∖ 𝔽_2`. Each unit group scheme is
`𝔾_m` times a unipotent group, so it is smooth and connected, and Lang applies. The plan has no copy of
the phrase.

## Adversarial pass (new and changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.26 definition | constant `E₀ × 𝕋_p`, `P` = Mumford class of `O(0)` | `φ_(O(0))` has degree `(deg O(0))² = 1`, an isomorphism on every fibre; `N = E₀ × ℙ¹` smooth with the Néron property (NeronModelsAndHeights §2.2 Checks) | a family | Check |
| 1.26 definition, degenerate | `A = D = 0`, `P = 0`, `N = M = ℙ¹` | `(𝕋_p, 𝕋_p, 0)` a dual pair (AbelianDualityAndLifting §1.1 Checks); `A_η = Spec K`; all Layer 2 groups `0` | a family | Check |
| 1.26 wrong variant | `A = D = E₀ × 𝕋_p`, `P = 0` | classifying map `D_η → Pic⁰(A_η) ≅ E₀ ⊗ K` is `0`, not an isomorphism as `E₀ ≠ 0` | excluded by the dual-pair clause | Check |
| 1.26 base of `N` | point `b` of 1.1 at the end `0` | closed point of `b` is `0 ∉ 𝕋_p`; `N(b) = E₀(k_p[[u]]) → E₀(k_p)` onto | `N` over the line needed | Check |
| 1.26(a) | constant family; zero family | `A_η ≅ N ×_(ℙ¹) Spec K = (N ×_(ℙ¹) 𝕋_p) ×_(𝕋_p) Spec K`; `a_η` = inclusion of the generic fibre; for `0`, `a_η = η_U : Spec K → 𝕋_p` | unique factor, cartesian | route written |
| 1.26(a) additivity | the group laws | `a_U∘a_η∘m_η = c∘m_η = m_N∘(c × c) = a_U∘m_A∘(a_η × a_η)`, and `a_U` is an open immersion (base change of `j`), so it can be cancelled | homomorphism | route |
| 1.26(b) | constant family | `P_η` = Mumford class of `O(0)` on `E₀ ⊗ K`, a duality | holds | — |
| 1.26 context | consumers 3.12 (AbelianDualityOnTori §3.9), Layer 4 (CrystalsAndSyntomicWindowsPartVII §1.1(g)) | AbelianDualityOnTori's dual pair asks for projective `A`, `D`; 1.26 asks for it | hypotheses cover the uses | projectivity in the definition |
| addition (d) and plan detail | `𝔽_3(T)`, `U = 𝔾_m`, `E₀ : y² = x³ − x`, push-out of `z² = T` | `ord_0(T) = 1`, `ord_∞(T) = −1`, both odd; classes from `(E₀/H)(O_v)` unramified | in `L_U(A)`, not in `Ш = 0`; excluded by (d)'s restriction | plan corrected; README Check |
| addition (d), `U = B` | `B = ℙ¹`, constant `E₀` | "trivial outside `U`" is empty; `H¹(B, G) ≅ Ш = 0` | agrees with the existing Check | — |
| 1.5 (C01) | `p = 2`, `n = 1`, `m = 1` | `k_p`-points `k_p^×` ∋ `α`; `𝔽_2`-points `{1}` ∌ `α` | `k_p`-points needed | wording |
| Needs added (3.10, 4.16–4.18 → 1.26) | the cycle test | 1.26 needs only AbelianDualityAndLifting §1.1 and NeronModelsAndHeights §§1.1, 2.2 | no cycle | — |

## Checks

Dependency check (board checkout's `merge-order/ORDER.txt`), output exactly:

```text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1076 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The totals follow the content checkout: an earlier run this round gave
178 roadmaps and 1075 edges on the same README. This roadmap's own supplier edges, read with
`depgraph.supplier_edges`, are 16 against 17 at the start of the round; the one removed is
TransferToTheTorus. With the board's `origin/main` ORDER, which now lists FunctionFieldLeadingTerms,
CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori, AbelianDualityOnToriPartII and
NeronModelsAndHeightsPartII: "checked as if placed after AbelianDualityOnToriPartII", "179 roadmaps, 1081
edges, 0 problem(s)".

Section check: 76 findings, all `UNRESOLVED: … : no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS
or UNSECTIONED line. The round started from 77; the four TransferToTheTorus lines are gone, and the
`*Needs:*` line of 1.26 adds three. Every remaining finding cites a board-only member of the family:
AbelianDualityAndLifting 6, AbelianDualityOnTori 11, AbelianDualityOnToriPartII 1, CrystalsAndSyntomicWindows 3,
CrystalsAndSyntomicWindowsPartVI 12, CrystalsAndSyntomicWindowsPartVII 19, FunctionFieldLeadingTerms 7,
NeronModelsAndHeights 14, NeronModelsAndHeightsPartII 3. None of these is on content main or in an open
roadmap pull request. All but CrystalsAndSyntomicWindowsPartVII have accepted designs on the board (table
under F02). The accepted FunctionFieldLeadingTerms design kept the same signed form with the same kind of
findings. This round did not change the form of those citations: no finding asks for it, and the
signs are right once the suppliers reach the content repository. The last two lines and the findings by
line:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 76 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| line | citations reported `no roadmap has that name` |
|---|---|
| 172 | CrystalsAndSyntomicWindowsPartVI §1.1; NeronModelsAndHeights §1.1 |
| 173 | CrystalsAndSyntomicWindowsPartVII §1.1 |
| 216 | CrystalsAndSyntomicWindowsPartVI §0.8; CrystalsAndSyntomicWindowsPartVI §1.1 |
| 218 | FunctionFieldLeadingTerms §5.18 |
| 268 | CrystalsAndSyntomicWindowsPartVI §1.1; FunctionFieldLeadingTerms §5.17; FunctionFieldLeadingTerms §5.18 |
| 310 | CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartVI §1.1 |
| 311 | FunctionFieldLeadingTerms §5.17 |
| 360 | CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindowsPartVII §2.3 |
| 361 | AbelianDualityOnTori §1.5 |
| 396 | CrystalsAndSyntomicWindowsPartVI §0.8; CrystalsAndSyntomicWindowsPartVI §1.1 |
| 398 | FunctionFieldLeadingTerms §5.17 |
| 446 | AbelianDualityAndLifting §1.1; NeronModelsAndHeights §1.1; NeronModelsAndHeights §2.2 |
| 515 | NeronModelsAndHeights §2.2 |
| 568 | AbelianDualityAndLifting §3.6; AbelianDualityOnTori §1.5; AbelianDualityOnTori §3.9 |
| 569 | NeronModelsAndHeights §2.3; NeronModelsAndHeightsPartII §3.3 |
| 613 | AbelianDualityOnTori §1.5; AbelianDualityOnTori §2.8 |
| 614 | CrystalsAndSyntomicWindowsPartVI §1.1 |
| 654 | NeronModelsAndHeights §2.2; NeronModelsAndHeights §2.3; NeronModelsAndHeightsPartII §3.3 |
| 656 | AbelianDualityAndLifting §3.6 |
| 657 | AbelianDualityOnTori §1.5; AbelianDualityOnTori §3.9; CrystalsAndSyntomicWindowsPartVII §1.1 |
| 710 | AbelianDualityOnTori §2.6; CrystalsAndSyntomicWindowsPartVI §1.1 |
| 711 | NeronModelsAndHeightsPartII §3.3 |
| 748 | CrystalsAndSyntomicWindowsPartVII §1.1; NeronModelsAndHeights §1.1 |
| 777 | AbelianDualityOnTori §2.6; FunctionFieldLeadingTerms §5.18 |
| 823 | FunctionFieldLeadingTerms §5.18 |
| 824 | AbelianDualityAndLifting §3.6; AbelianDualityOnTori §2.14 |
| 825 | AbelianDualityOnTori §3.9; AbelianDualityOnToriPartII §3.12 |
| 902 | CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindowsPartVII §1.1 |
| 903 | CrystalsAndSyntomicWindows §2.3; NeronModelsAndHeights §3.4 |
| 958 | CrystalsAndSyntomicWindowsPartVII §1.1 |
| 959 | AbelianDualityAndLifting §1.1; CrystalsAndSyntomicWindowsPartVII §2.2 |
| 1003 | NeronModelsAndHeights §3.4 |
| 1055 | AbelianDualityAndLifting §1.1; CrystalsAndSyntomicWindowsPartVII §1.1; CrystalsAndSyntomicWindowsPartVII §2.2 |
| 1056 | CrystalsAndSyntomicWindows §2.3; NeronModelsAndHeights §3.4 |
| 1084 | NeronModelsAndHeights §2.2; NeronModelsAndHeights §3.4 |
| 1085 | CrystalsAndSyntomicWindowsPartVII §1.1 |
| 1109 | CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindowsPartVII §1.1 |
| 1110 | CrystalsAndSyntomicWindowsPartVII §2.3 |
| 1133 | CrystalsAndSyntomicWindowsPartVII §1.1; CrystalsAndSyntomicWindowsPartVII §2.2; CrystalsAndSyntomicWindowsPartVII §2.3 |
| 1159 | CrystalsAndSyntomicWindowsPartVII §2.2 |
| 1188 | NeronModelsAndHeights §2.2 |
| 1208 | CrystalsAndSyntomicWindowsPartVII §1.1; CrystalsAndSyntomicWindowsPartVII §2.3; CrystalsAndSyntomicWindowsPartVII §3.9 |

No gate failures were listed for this round.

## For the maintainer

- TransferToTheTorus has no design. FunctionFieldLeadingTerms (accepted design, §§1.1–1.3 cited in eight
  Needs items) and CrystalsAndSyntomicWindowsPartVII (design under review, §1.1(g)) still cite its §1.1
  for families. This roadmap now states the torus-window case itself (1.26), with a sentence and a plan
  entry saying it belongs in TransferToTheTorus Layer 1. When TransferToTheTorus is designed and placed
  before this roadmap, the port can cite its section instead of 1.26.
- New id 1.26 in this roadmap. No consumer cites it yet; FunctionFieldLeadingTermsPartIII and Part IV,
  which use the packages, may cite it for families.
- No name other roadmaps cite was changed or removed.
- Ownership against open pull requests: the family carrier was searched by object. I read the board
  designs above. I ran `roadmaps grep -i --fixed --readme-only` over main and the open roadmap pull requests
  for "families over a window", "families over the torus" and "dual abelian famil": no match. For "family
  over the torus" the one match is BauerFurutaInvariants (a Jacobian torus), which is unrelated. The
  planned owner is TransferToTheTorus (triage), named in 1.26.

## Filed text

| filed section | where | row |
|---|---|---|
| Taken from other parts: "TransferToTheTorus §1(a): a family f over the window …" | 1.26 (with the sentence that it belongs in TransferToTheTorus Layer 1), plan `gaps` entry `family-over-the-torus-window` | recorded as a supplier gap: the section check refuses the citation (`TransferToTheTorus §1.1: no roadmap has that name`, and that roadmap has a triage only). The filed data are stated in full (dual abelian schemes over `𝕋_p` with `P`, generic fibres with `P_η`, Néron models over `ℙ¹`, cartesian maps) |
| §5 (soundness of the unit condition; Lang for units) | 1.5(b) route | reworded (C01: `k_p`-points in the inverse-limit description); statement unchanged |
| §10 Needs, the addition to NeronModelsAndSemistableAbelianVarieties | plan `gaps` entry `nm-connected-neron-localization-open-curve`; README planned addition | plan synopsis corrected: F01 (the README's clause (d) was already right and is unchanged; one Check added) |

## Beyond the filed text

- 1.26: the generic arrows (a) and the generic duality (b) are proved, and the four Checks are added.
- In the planned addition: the negative-control Check that clause (d) needs its restriction to classes
  trivial outside `U`.

## Doubts about the filed text

None new.
