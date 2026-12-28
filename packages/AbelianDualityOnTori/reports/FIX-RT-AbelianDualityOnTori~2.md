# FIX-RT-AbelianDualityOnTori~2: repair of red-team round 2 (passes a and b)

Neither pass raises a finding; both accept. Pass a gives three small corrections and two format notes;
pass b gives two small corrections and two format notes. Two items overlap: pass a C03 and pass b C02
(the list of downstream consumers), and pass a N01 and pass b N01 (the id F.9). I verified each item.
Applied: every small correction, and pass a N02 and pass b N02. Not actionable: the shared note on the
id F.9, which is settled at merge time.

## RT-AbelianDualityOnTori~2a/C01 (small correction) — applied

3.11, last Check: "…, which is why step 4 of (c) uses torsion and not vanishing" → step 4's group is
`H²(ar) = HC²(GM_p) = 0`: the kernel of restriction to `H²(Spec L_p, 𝔾_m)²` (1.5 (c)), on which `χ ∪ T`
has invariant `±χ(φ) ≠ 0` at `0` (Milne II, Proposition 2.6); the route needs only torsion (2.8 (e)).

Evidence. `H¹_c → H²_c → H²(U_p, 𝔾_m) → ⊕_v H²(Spec L_p, 𝔾_m)` is exact and `H¹(Spec L_p, 𝔾_m) = 0`
(`L_p` is a field, so 1.5 (c) with `R = L_p`). `H²(U_p, 𝔾_m) = ℚ/ℤ` is spanned by the classes `χ ∪ T`.
For an unramified `χ`, the local invariant of `χ ∪ a` is `χ(Frobenius)·ord(a)`. At `0`, `ι_0(T) = T` has
order `1`; at `∞`, `ι_∞(T) = T⁻¹` has order `−1`. So the map is `χ ↦ (χ(φ), −χ(φ))` up to a global sign,
which is injective. Milne, *Arithmetic Duality Theorems*, II, Proposition 2.6 (p. 169; MilneADT line 6257)
states `H²_c(U, 𝔾_m) = 0` for compact support through the henselian local fields. The henselian and the
complete fields have the same `H¹` and Brauer groups of `𝔾_m`, so `H²_c` is the same group. I added `3.11`
to the manifest's `cited_for` for MilneADT.

## RT-AbelianDualityOnTori~2a/C02 (small correction) — applied

`additions/open-curve-gm-trace.md`. Sketch (b), "torsion as every positive-degree cohomology group of a
profinite group (Stacks, Lemma 59.57.6, Tag 0DV3)", now reads "… with discrete coefficients (Tau Ceti
`TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`; Stacks, …)". The declaration is on the
unit's needs line, and the README contract with ArithmeticGaloisDuality names it beside the Stacks
locator.

Evidence. Pinned Tau Ceti `RepresentationTheory/Homological/ContCohomology/Torsion.lean:126`:
`isAddTorsion_continuousCohomology (n : ℕ) : IsAddTorsion (continuousCohomology (n + 1) X)`, for a
compact group and a representation with discrete underlying module. `Ẑ` acts on `Γ(U_k̄, O)^×`
discretely, so it applies in degree `2`.

## RT-AbelianDualityOnTori~2a/C03, RT-AbelianDualityOnTori~2b/C02 (small correction) — applied

Downstream consumers. AbelianDualityOnToriPartII gains `1.1 (c)`, `1.2 (b)`, `1.3 (d)`, `2.7 (c)`,
`2.8 (b)–(e)`, `2.14`, `3.9 (a)–(e)`, `3.11 (a)–(e)` and `3.12 (d)`. FunctionFieldLeadingTerms goes from
`1.3 (a)–(c)` to `1.3 (a)–(e)` and gains `1.13`. FunctionFieldLeadingTermsPartII is now `§§1.5 (a)–(c), 2.6 (b),
2.8 (a), 2.8 (c), 2.14 and 3.9 (a)–(e)`.

Evidence. I read each consumer's own contract with this roadmap:
- AbelianDualityOnToriPartII, `### From TauCetiRoadmap.AbelianDualityOnTori` at the head of its open pull
  request (0cf6c37);
- the FunctionFieldLeadingTerms package README (its job branch, PKG commit 5469cc1), lines 1754–1762:
  "§1.3 clauses (a)–(e) … §1.13";
- the accepted FunctionFieldLeadingTermsPartII design on board main (7802c7f), lines 1420–1426.

Pass a's list and pass b's list are both contained in these contracts. The Part III and Part IV bullets
already agree with their texts.

## RT-AbelianDualityOnTori~2a/N01, RT-AbelianDualityOnTori~2b/N01 (format note) — not actionable in this package: the renumbering happens at merge time, in whichever change merges second

TwistedBundlesAndHermitianPencilsPartIV, at the head of its open pull request and as a board package,
adds `### F.9 Gerbes neutralised along a closed subscheme` to EtaleCohomologyFoundations Layer EC.5.
F.9 is also the next free id after F.3a on main, and the worker's placement check takes that id
(`additions.apply_package`: 0 problems, no remap). The brief's rule for two adders of one id is that the
second to merge renumbers its addition and its citations. No edit of this package decides the order.

## RT-AbelianDualityOnTori~2a/N02 (format note) — applied

1.13, second Check: "The lower shriek of EtaleCohomologyFoundations §0.8, and with it …" → "… §0.8 (used
by this Check only), and with it …". On main, §0.8 is *Algebraic proper supports and finite traces*,
whose lower shriek §F.2.5 uses on its torsion domain. The section's own route does not use it.

## RT-AbelianDualityOnTori~2b/C01 (small correction) — applied

`additions/open-curve-gm-trace.md`, sketch of (a): "with the same two terms; the five lemma, applied to
these short exact sequences" → on sheaves of `ℤ/n`-modules, `Hⁱ(Y, −)` and `Hⁱ(fibre(1 − φ))` are
δ-functors, effaceable, with `h_G` bijective in degree `0`, so `h_G` is bijective throughout. The five
lemma remains for the kernel and cokernel in `𝔾_m/n` and the fibres.

Evidence. The reviewer is right: the old ladder had no map between the left terms that was known to be
bijective. In the new route:
- Effaceability uses `Hⁱ(Y_k̄, I) = colim_m Hⁱ(Y_(𝔽_(q^m)), I) = 0`. This follows from
  SchemeAndStackFoundations §2.15 (`etale_cohomology_limits`; `Y` is affine) and from the fact that
  restriction along an étale map preserves injectives.
- `H¹` of the fibre is then `H⁰(Y_k̄, I)_φ ≅ H¹(Ẑ, H⁰(Y_k̄, I))` (`TauCeti.zHat.h1AddEquivCoinvariants`,
  a torsion module). It injects into `H¹(Y, I) = 0` by the low-degree exact sequence of §2.15's spectral
  sequence.
- The cohomology sheaves of `𝔾_m/n` are killed by `n` (the old text said "torsion").

`TauCeti.zHat.cohomologicalDimension_eq_one` no longer enters the route and leaves the needs line;
§R02.4.9 still uses it. The same five-lemma step occurs nowhere else: §R02.4.9 reads its exact sequence
off one spectral sequence, and 1.4 only describes.

## RT-AbelianDualityOnTori~2b/N02 (format note) — applied

3.12: "*Needs:* §§1.2, 1.3, 1.4, 2.6, 2.7, 2.8, 2.14 and 3.10" → "… 2.14, 3.9 and 3.10", and the same in
the Dependencies of Layer 3.

Evidence. The statement uses the extensions at a point, `B^t` and `δ_E` of 3.9 (a), and traces (3.9 (b)).
3.9 needs §§1.1, 1.5, 2.6 and 2.8, so no cycle arises (the section check reports 0 findings).

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.11 Check: `HC²(GM_p) = 0` | `p` any, characters `χ` of `Ẑ` of order `m`; `χ = 0` | `H²(U_p, 𝔾_m) = 0 ⊕ ℚ/ℤ`; invariants at `0`, `∞`: `(χ(φ), −χ(φ))`, nonzero for `χ ≠ 0`; kernel `0`; `H¹(Spec L_p, 𝔾_m) = 0` | `HC²(GM_p) = 0`, as Milne II.2.6 | Check corrected |
| 3.11 step 4 needs only torsion | frame `GM_p`, `deg` on `im H²(hs)` | `H²(ar) = 0` here, torsion in general (2.8 (e)); `ℤ` torsion-free | step valid as written | none |
| §R02.4.10 (a): `h_G` quasi-iso, `G = ℤ/ℓ` on `𝔾_m/𝔽_q` | `(q, ℓ) = (3, 2)` (`ℓ ∣ q − 1`) | `H⁰`: `ℤ/2` both; `H¹`: order `4` both (`(ℤ/2)_φ` and `ℤ/2(−1)^φ = ℤ/2`); `H²`: `ℤ/2(−1)_φ = ℤ/2` both | equal orders | none |
| same | `(q, ℓ) = (5, 3)` (`φ` acts on `ℤ/3(−1)` by `2`) | `H⁰ = ℤ/3`, `H¹ = ℤ/3`, `H² = 0`, on both sides | equal | none |
| same, torsion hypothesis needed | `Y = Spec 𝔽_q`, `G = ℤ` | `H¹(𝔽_q, ℤ) = Hom_cont(Ẑ, ℤ) = 0`; fibre `H¹ = ℤ_φ = ℤ` | not iso: restriction to `ℤ/n`-modules needed | sketch says `ℤ/n`-modules |
| same, `h` itself not a quasi-iso | `U = 𝔾_m/𝔽_p`, `G = 𝔾_m` | `H¹`: `Pic = 0` against `ℤ`; `H²`: `ℚ/ℤ` against `0`; after `/n`: `H²` of order `n` on both sides | only `h/n` is a quasi-iso, as (a) states | none |
| same, effaceability | injective `ℤ/n`-sheaf `I` | `Hⁱ(Y_k̄, I) = 0` for `i > 0`; fibre: `H⁰ = H⁰(Y_k̄, I)^φ`, `H¹ = H⁰(Y_k̄, I)_φ ↪ H¹(Y, I) = 0` | both effaceable | none |
| same, degenerate | `n = 1` | sheaves of `ℤ/1`-modules are `0`; `RΓ/1` acyclic | trivially true | none |
| §R02.4.10 (b) torsion input | `Ẑ` on `k̄[T, T⁻¹]^× = k̄^× × T^ℤ`, degrees `0`, `2` | `H⁰ = 𝔽_q^× × ℤ` not torsion (excluded: `n + 1 ≥ 1`); `H² = 0 ⊕ ℚ/ℤ` torsion | as the declaration states | citation added |
| 3.12 needs with 3.9 | Needs graph | 3.9 → {1.1, 1.5, 2.6, 2.8}; 3.12 → {…, 3.9, 3.10}; 3.10 → 3.9 | acyclic | needs line |
| Downstream consumers | each consumer's contract | ids listed equal those the contracts name | exact | list completed |

## Supplier citations of the changed sections

The unit §R02.4.10 and the sections 1.13 (a Check), 3.11 (a Check) and 3.12 (needs line) changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package (PKG branch, bd81586) | yes: (e) banks, cospans and pockets, complexes of global sections | id in the Dependencies |
| 1.13 | NeronModelsAndHeights §1.1 | head of its open pull request (f376c6a) | yes: (b) the line, ends `0`, `∞` closed places of degree one | head moved since round 2; content unchanged |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | main | yes: *Compact-support cohomology* on the torsion domain of §0.8 | |
| 1.13 | EtaleCohomologyFoundations §0.8 | main | yes: the canonical lower shriek on its torsion domain | used by the second Check only |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | unit of this package | yes | id shared with an open pull request (N01) |
| 1.13 | DefectOfValuedFields §4.1 | main | yes: *Completion, henselianity and Krasner's lemma* | |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement cochains) | head that adds RankGapsOnThickCrosses (d6083f1, `### 2.28`) | yes: Godement resolution from geometric points | cited by title |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package (PKG branch, bd81586) | yes: (a) frames, (b) the cup product, (i) the compact frame and end classes | |
| 3.11 | NeronModelsAndHeights §1.1 | head of its open pull request (f376c6a) | yes: (b) | |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes: `curve_Gm_cohomology` | |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement cochains) | head that adds RankGapsOnThickCrosses | yes | |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.10) | unit of this package | yes: (a)–(c) | sketch of (a) repaired here |
| 3.12 | AbelianDualityAndLifting §1.1 | board package (main 7802c7f) | yes: groups over a base, dual pairs | id in the Dependencies |
| 3.12 | AbelianDualityAndLifting §2.3 | board package | yes: (étale multiplication), from GroupSchemesOverABase §5.6 | |
| 3.12 | AbelianDualityAndLifting §3.6 | board package | yes: (e) (divide), (realize) over every scheme | |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes: `[n]` finite locally free, étale where `n` is invertible | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | head of its open pull request (f01f9a3) | yes: the sheaf `A_s` | |
| R02.4.10 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` for every scheme | |
| R02.4.10 | SchemeAndStackFoundations §2.15 | main | yes: `hochschildSerre_galois_covering`, continuous version for a profinite Galois covering; `etale_cohomology_limits` for qcqs limits with affine transitions | both used by the new sketch of (a) |
| R02.4.10 | SchemeAndStackFoundations §2.16 | main | yes: `curve_Gm_cohomology` | |

## Checks

- Elaboration: I ran `lake env lean` on `packages/AbelianDualityOnTori/Suggested.lean` from the content
  checkout. It gave one warning, `78:8: declaration uses 'sorry'` (the theorem), and no error; it took
  8 s. `Suggested.lean` is unchanged this round.
- `#check @`: I ran it on `Splits`, `Lock` and `splits_of_forall_prime_lock` in a scratch copy, inside
  the namespace. The types are those of `signatures.md` and of README 2.6 (b)–(d). `[AddGroup.FG Y]` is in
  the theorem's own signature, and no section binder is lost.
- Dependency check: `depcheck: 157 roadmaps, 1033 edges, 0 problem(s)`. There is no UPWARD, CYCLE or
  `moved:` line.
- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Full gate on a scratch copy of the three package files: every count is `0` except `git=1`. That one
  comes from the copy not being a repository.
- Supplier additions: `additions.apply_package` against main reports 0 problems, with no id remapped
  (F.0.A3, F.9, R02.4.9 and R02.4.10 as carried). The text scans of the changed unit are clean. The
  scan's no-imports hit applies to Lean files only.

## For the maintainer

- `scratch/overlaps.md` says "EtaleCohomologyFoundations §F.9 … #8224 defines it … that pull request must
  merge first". That is a false lead. This roadmap cites its own unit §F.9 (compact support as a fibre
  over the henselian local fields), not the §F.9 of that pull request (gerbes). The two additions share an
  id (N01 above), which is no dependency.
- One id is still defined only by an open revision: GaloisActionOnEtaleCohomology §2.7 (a), at the head
  that adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII.
- No Lean name changed, and no name that other roadmaps cite changed. The unit §R02.4.10 keeps its
  statement; only its route changed.
- Ownership against open pull requests: no construction was added this round, and the new citations are
  a pinned Tau Ceti declaration and a Milne locator.

## Beyond the filed text

- §R02.4.10 (unit): the route of (a) is now the δ-functor argument on sheaves of `ℤ/n`-modules. The
  torsion step of (b) cites `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`.
- 3.11: the last Check also computes `HC²(GM_p) = 0`, citing Milne, *Arithmetic Duality Theorems*, II,
  Proposition 2.6.
- 3.12: 3.9 is on the needs line.
- Downstream consumers: the lists now match the consumers' contracts.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §11 (the trace; Needs: the second addition to ArithmeticGaloisDuality) | 3.11; ArithmeticGaloisDuality §R02.4.10 (unit) | same statements; one Check of 3.11 extended; the unit's route of (a) and one citation of (b) repaired |
| §12 (the step at a prime `ℓ ≠ p`) | 3.12 | same statement; the needs line adds 3.9, whose definitions (extensions at a point, `δ_E`, traces) the filed statement already uses |
