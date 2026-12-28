# FIX-RT-FunctionFieldLeadingTerms~1

Repair of red-team round 1 (passes a and b) on the package of FunctionFieldLeadingTerms. Files changed:
`packages/FunctionFieldLeadingTerms/README.md`, `packages/FunctionFieldLeadingTerms/sources.toml` (one
entry added). `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-FunctionFieldLeadingTerms~1a/F01, RT-FunctionFieldLeadingTerms~1b/C01 (P2) — applied differently

NeronModelsAndHeights, now an open roadmap pull request, is signed on the *Needs:* lines of 1.27, 1.5 and
2.25 (`NeronModelsAndHeights §1.1 (clause (b))`) and leaves the Conventions bullet "Citations". The five
board-only suppliers keep the parenthetical form: the signed form, and even the bare one, makes the
section check refuse the README (evidence below).

## RT-FunctionFieldLeadingTerms~1a/F02, RT-FunctionFieldLeadingTerms~1b/F01 (P2) — applied differently

2.25(d): "(excision, §0.7, with §F.2.5)" → EtaleCohomologyFoundations Layer EC.5's section on compact
support as a fibre over the henselian local fields (AbelianDualityOnTori's addition), plus
SchemeAndStackFoundations §2.15 for Galois groups → cohomology; both on 2.25's *Needs:*, Dependencies,
contracts. 2.7(g): that addition needs a proper curve, `P` need not be; §2.15's local inputs added instead.

## RT-FunctionFieldLeadingTerms~1a/C01 (small correction) — disputed

FunctionFieldLeadingTermsPartIV has an accepted design in the board's merge order (line 565) whose §3.9(b)
proves the class of the sign, as the filed status of 1.5 says; Part II also has one (line 567). Part III
and TransferToTheTorus appear only as consumers and in the filed end goal. "Planned" would be process
wording. No edit.

## RT-FunctionFieldLeadingTerms~1a/C02 (small correction) — applied

The reviewer's second option, as filed: the Status of 2.7 now says the instance of the class of cells is
"a known theorem, by the route above through 2.25, and not a target of this roadmap: no section states
that the cells of a cut are cells for `(p, ℓ)`". 5.20(c) is unchanged.

## RT-FunctionFieldLeadingTerms~1a/N01 (format note) — applied

The route of 4.23(b) now gives the classical locator of the determinant formula: Deligne, *La conjecture
de Weil. I*, (1.14.1)–(1.14.3), p. 279 (Grothendieck's formula for a `ℚ_ℓ`-sheaf), read in the Numdam
scan. New References entry and `sources.toml` key `deligne-weil-i`, the key EtaleCohomologyFoundations'
manifest uses.

## RT-FunctionFieldLeadingTerms~1a/N02 (format note) — applied

Conventions: "Bases, their function fields and windows are those of …PartIII §1.1" → bases and function
fields from that roadmap's Conventions, windows from its §1.1, clause (c). The same split in its supplier
contract and in Layer 1's Dependencies ("§1.1 (windows)").

## RT-FunctionFieldLeadingTerms~1a/N03 (format note) — applied

Route of 4.23(b): "`A[ℓ^n]` is finite étale of rank `ℓ^(2gn)`" → the relative dimension `g` is locally
constant, and over each of the finitely many open and closed parts where it is constant `A[ℓ^n]` has rank
`ℓ^(2gn)`; "lisse of fixed rank" → lisse, of constant rank on each part.

## RT-FunctionFieldLeadingTerms~1b/C02 (small correction) — applied

Downstream consumers aligned with the consumers' designs: Part III's entry adds 2.7(e) and 2.25 (its open
design's contract); Part IV's now names 1.1, 1.2, 1.3(a) and 1.5(b), which it proves, and says its
assembly names 2.7, 4.15 and 5.20 as homes of the library's terms (its accepted design).

## RT-FunctionFieldLeadingTerms~1b/N01 (format note) — applied

The Conventions bullet "Acceptance test" no longer calls 1.3(b) a headline: the Lean file states the
second headline (3.22) and the last equality of the third headline (5.24(c)), the `ℓ`-adic reading of a
lead (1.3(b)), as the module docstring says.

## Evidence for the finding on the citation form (1a/F01, 1b/C01)

State of the six family suppliers today. NeronModelsAndHeights is open roadmap pull request 9780 (head
f376c6a); its §1.1(b) (the line, the torus inclusion, the ends) and §2.2(a) (Néron models over a base)
state what 1.27, 1.5 and 2.25 use. NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting and AbelianDualityOnTori have accepted
designs on the board's main (merge-order lines 552–563) and no README on the content repository's main
or in any open roadmap pull request (`roadmaps list`; `roadmaps resolve` lists them as found nowhere).

Section-check probes, each a copy of the README run with `gate --sections … --name FunctionFieldLeadingTerms`:

| copy | change | result |
|---|---|---|
| orig | none | 0 findings, exit 0 |
| p1 | NeronModelsAndHeights signed on 1.27, 1.5, 2.25 | 0 findings, exit 0; "read against the head …: NeronModelsAndHeights (#9780 at f376c6a)" |
| p2 | p1 + 2.6's line `AbelianDualityOnTori §1.2 (clause (a))` | `UNRESOLVED: …README.md:517: AbelianDualityOnTori §1.2: no roadmap has that name`, 1 finding, exit 1 |
| p3 | p1 + 2.6's line `AbelianDualityOnTori 1.2 (clause (a))` (bare) | the same `UNRESOLVED` line, exit 1 |

The worker blocks on `UNRESOLVED` (the check's own summary: "CYCLE, UNRESOLVED and HELD … block"), so
the signed form the review asks for cannot be submitted for the five board-only roadmaps, and the bare
form fails the same way. The merge-order edges are not lost: the dependency check reads the signed
citations in the Dependencies paragraphs and the supplier contracts (pass b ran it with the six suppliers
placed after this roadmap and got a `moved:` line naming all six). The parenthetical form is the one that
passes until those roadmaps have a README the check can read; the port signs them then.

## Evidence for the finding on 2.25(d) (1a/F02, 1b/F01)

The section that AbelianDualityOnTori adds was read in its package at the head of its board pull request
(4c34304, `additions/compact-support-henselian-fibre.md`, unit `F.9` at the end of
EtaleCohomologyFoundations Layer EC.5): for a field `k`, a proper `k`-scheme `X`, closed points with
discrete valuation local rings and a sheaf with torsion stalks on the complement `U`, `RΓc(U, F)` is,
naturally in `F`, the fibre of restriction to the fraction fields of the henselisations. Instance used
in 2.25(d): `k = k_p`, `X = ℙ¹` over `k_p` (proper), the points `0`, `∞` (local rings `k_p[T]_(T)` and
`k_p[1/T]_(1/T)`, discrete valuation rings), `F = B_U` torsion. SchemeAndStackFoundations §2.15 on main
states `etale_galois_comparison` for every field and every sheaf, `gabber_affine_proper_base_change` for
torsion sheaves on henselian pairs and `etale_cohomology_limits`.

The README cites the addition by its layer and title, as AbelianDualityOnTori's own *Needs:* line does:
EtaleCohomologyFoundations is on main, the id `F.9` exists only in another package's unit (and the last
unit of Layer EC.5 on main is `F.2.7`, so the id the worker gives may differ), and a section id that main
lacks is `UNRESOLVED` on a *Needs:* line. Probes on copies of the README with the NeronModelsAndHeights
signing: the layer-and-title form with SchemeAndStackFoundations §2.15 on 2.25's line gave 0 findings,
exit 0; `EtaleCohomologyFoundations §F.9` in its place gave
`UNRESOLVED: …README.md:777: EtaleCohomologyFoundations §F.9: not in the README`, exit 1.

Why 2.7 is repaired differently. The bridge class's clause 3 asks `P` to be smooth, separated and
quasi-compact, not proper. Witness: `k` algebraically closed, `P = 𝔸¹`, the points `0` and `1`,
`U = 𝔸¹ ∖ {0, 1}`, `f = id`, `R = ℤ/ℓ` (`ℓ` invertible). The pocket's compact `H¹` is
`coker(ℤ/ℓ → (ℤ/ℓ)²) = ℤ/ℓ` (the restriction of `H¹(U, ℤ/ℓ) = (ℤ/ℓ)²`, the Kummer classes of `T` and
`T − 1`, to the two punctured disks is injective), and the target's `H¹` is
`coker(H⁰(𝔸¹) → ⊕ H⁰(disk)) = ℤ/ℓ`: clause 3 holds. But `H¹_c(U, ℤ/ℓ) = (ℤ/ℓ)²` (three points
removed from `ℙ¹`), so the compact-support statement of the addition, which needs a proper `X`, is not
what clause 3 compares. The local inputs of the same route (excision, limits, Gabber, equal Galois
groups) are; the remark keeps the filed pointer to AbelianDualityOnTori's route and says so. The addition
still reaches 2.7 through 2.25, which 2.7's *Needs:* line cites.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.25(d) via the addition, constant pocket | `B_U = ℤ/ℓ^k` on `𝔾_m ⊗ k_p`, ends `L_p^g` | `H⁰` of the fibre: kernel of the diagonal `ℤ/ℓ^k → (ℤ/ℓ^k)²` = `0`; `H¹`: cokernel of the diagonal `ℤ/ℓ^k`, kernel of `H¹(𝔾_m) → ⊕ H¹(K^h_v)` = `0` (Kummer class of `T` ↦ uniformiser, order `ℓ^k`); `H²`: `H²(𝔾_m) = 0`, `H¹(K^h_v, ℤ/ℓ^k) = ℤ/ℓ^k(−1)` each, cokernel of `x ↦ (x, −x)` = `ℤ/ℓ^k(−1)` | agrees with `H^j_c(𝔾_m, ℤ/ℓ^k)` = `0, ℤ/ℓ^k, ℤ/ℓ^k(−1)` and the existing Check of (d) | route recited |
| 2.25(d), the field step | `K^h_0` against `k_p((X))` | `K^h_0` algebraic over the countable `k_p(T)`, `k_p((X))` uncountable; Galois groups equal by DefectOfValuedFields §4.1 | fields differ, cohomology agrees | `etale_galois_comparison` cited |
| 2.25(d), wrong variant | the function field `k_p(T)` in place of `K^h_v` | `H¹(k_p(T), ℤ/ℓ)` contains the independent Kummer classes of all `T − a` | the fibre would not be `RΓ_c`: the henselisation is needed | none |
| 2.25(d), `L_p^g` henselian | `L_p^g = ∪ 𝔽_(p^n)((T))` | a monic polynomial over `L_p^g` has its coefficients in one `𝔽_(p^n)((T))`, complete, where Hensel's lemma applies | henselian | none |
| 2.7(g) remark | `P = 𝔸¹`, `U = 𝔸¹ ∖ {0, 1}`, `R = ℤ/ℓ` | pocket `H¹` = `ℤ/ℓ`, target `H¹` = `ℤ/ℓ`, `H¹_c(U)` = `(ℤ/ℓ)²` | clause 3 holds; the compact-support form does not apply | local inputs cited |
| 2.7(g) remark, proper case | `P = ℙ¹`, `U = 𝔾_m`, standard disks | both sides `ℤ/ℓ` in degree `1` (the Check of 2.7) | holds | none |
| 4.23(b), rank | `X = Spec k ⊔ Spec k`, `A = E ⊔ E × E` | `A[ℓ^n]` of rank `ℓ^(2n)` and `ℓ^(4n)` on the two parts; no single `g` | the old sentence needed a constant `g` | locally constant `g` |
| 4.23(b), Weil I (1.14.3) | `X = Spec 𝔽_q`, `F₀ = V_ℓE` | geometric Frobenius eigenvalues `α⁻¹, β⁻¹`: `det(1 − tF)⁻¹ = (1 − (a/q)t + t²/q)⁻¹` | agrees with the Check "A point" of 4.23 | locator added |
| Conventions, bases | DivisorClassesOnSurfacesOverFiniteFieldsPartIII at f01f9a3 | "Bases" bullet of its Conventions defines bases, `K`, `η`; §1.1(c) defines windows | the old sentence put bases in §1.1 | split |
| 1.5(b) status (C01) | FunctionFieldLeadingTermsPartIV design §3.9(b), (c) on the board's main | proves the class of the sign given five classes, and from `(R₀)_(𝔽_p)` alone | the filed status holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.27 | NeronModelsAndHeights §1.1 (clause (b)) | yes, at the head f376c6a of its open pull request | yes | the line, the torus inclusion, the window |
| 1.27 | NeronModelsAndHeights §2.2 (clause (a)) | yes, same head | yes | Néron models of a commutative group over the function field |
| 1.5 | NeronModelsAndHeights §1.1 | yes, same head | yes | the torus and its ends |
| 2.7 | SchemeAndStackFoundations §2.15 | yes, main | yes | limits, Gabber for henselian pairs, field cohomology as Galois cohomology |
| 2.25 | NeronModelsAndHeights §1.1 (clause (b)) | yes, same head | yes | the torus as the complement of the ends in `ℙ¹` |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 (its section on compact support on a curve as a fibre over the henselian local fields) | in the AbelianDualityOnTori package, head 4c34304, unit `F.9` | yes | any field, proper `X`, discrete valuation local rings, torsion stalks |
| 2.25 | SchemeAndStackFoundations §2.15 | yes, main | yes | `etale_galois_comparison` for every field |

## Checks

`lake env lean` on `packages/FunctionFieldLeadingTerms/Suggested.lean` (unchanged), from the content
checkout: exit 0, 11 s; the only messages are the two `declaration uses 'sorry'` warnings (lines 83 and
102). `#check @` on all six declarations in one scratch file: each elaborated type is the one in
`signatures.md`, every binder in the declaration's own signature; nothing changed.

`depgraph.sign_problems` (the worker's reader) on the new README against the old: `[]` for the changed
lines, and `0` problems on the whole README.

Dependency check, on the final README:

    depcheck: 157 roadmaps, 1041 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The totals move with the board's state between runs: run back to back,
the README before this repair and the final README both gave `depcheck: 158 roadmaps, 1048 edges, 0
problem(s)`, so the repair adds and removes no roadmap edge (SchemeAndStackFoundations and
EtaleCohomologyFoundations were suppliers already).

Section check, on the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); NeronModelsAndHeights (#9780 at f376c6a)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the final README: the five board-only family suppliers as found nowhere (expected:
they have no README on main or in an open roadmap pull request) and no Lean name found nowhere.

## For the maintainer

- When NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI,
  AbelianDualityAndLifting and AbelianDualityOnTori reach the roadmap repository (or open roadmap pull
  requests), the parenthetical citations on the *Needs:* lines and the Conventions bullet "Citations" can
  be replaced by the signed form; the Dependencies paragraphs and contracts already use it.
- 2.25 depends on the section that AbelianDualityOnTori's package adds at the end of
  EtaleCohomologyFoundations Layer EC.5 (unit `F.9` there); it is cited by layer and title, so a
  renumbering at the port needs no change here.
- Ownership against open pull requests: no new object is stated here; the cited addition is
  AbelianDualityOnTori's.

## Beyond the filed text

The locator Deligne, *La conjecture de Weil. I*, (1.14.1)–(1.14.3), p. 279, for the determinant formula
of 4.23(b) (with its manifest entry); the citations of SchemeAndStackFoundations §2.15 and of the
section AbelianDualityOnTori adds to EtaleCohomologyFoundations Layer EC.5 in the route of 2.25(d); the
local inputs of the bridge remark of 2.7(g). No new target, Lean declaration or supplier addition.

## Doubts about the filed text

The filed remark on the bridge class (§7) cites "DAS I §1: its addition and the step to the completions
after it" for the comparison of henselian with complete local cohomology. That addition is stated for a
proper curve, while the class's `P` need not be proper (witness above); the remark keeps the filed
pointer and adds the local inputs that make it hold for every `P`.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5 | 1.5 | same; the *Needs:* line signs NeronModelsAndHeights §1.1 (1a/F01); status "proved in Part IV" kept as filed (1a/C01 disputed) |
| §7 | 2.7 | same statements; the bridge remark keeps the filed citation of AbelianDualityOnTori's route and adds its local inputs (1b/F01); the Status says the instance is not a target here (1a/C02) |
| §7(e) route | 2.25(d) | corrected: F04 of the design's repair, kept; its citation of compact support as a fibre now names AbelianDualityOnTori's addition to EtaleCohomologyFoundations Layer EC.5 and SchemeAndStackFoundations §2.15 (1a/F02, 1b/F01) |
| Scope (the four parts) | Downstream consumers | reworded to the consumers' designs (1b/C02) |
