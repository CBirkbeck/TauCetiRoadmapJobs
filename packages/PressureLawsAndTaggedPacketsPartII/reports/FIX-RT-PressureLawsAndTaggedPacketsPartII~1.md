# FIX-RT-PressureLawsAndTaggedPacketsPartII~1

There were two red-team reviews, RT-PressureLawsAndTaggedPacketsPartII~1a (file `RT-PressureLawsAndTaggedPacketsPartII_r1a.md`) and ~1b (file `_r1b.md`). Both accepted the roadmap and raised no finding (no R or F items). Between them they made four small corrections (~1a/C01, ~1b/C01–C03) and four format notes (~1a/N01–N02, ~1b/N01–N02).

- All four small corrections are applied.
- ~1a/N01 and ~1b/N02 are applied.
- ~1b/N01 asks for nothing before the port. Nothing was changed for it.
- ~1a/N02 is disputed. Its section is below.

The two `## For the human reviewers` sections were read but not acted on, as the brief requires.

## RT-PressureLawsAndTaggedPacketsPartII~1a/N02 (format note) — disputed

The note asks to mark three cross-references "(used by the Check only)":
- the 1.1 Check citing 1.13;
- the 2.6 Check citing 1.4 and 2.7;
- the 1.3 Status line naming 3.11.

The house rules say that forward pointers are ordinary prose kept outside the `*Needs:*` paragraph. All three already stand there, so each Needs line is exact as written. The note itself says none of them makes a cycle. The section check passes with 0 findings.

The proposed parenthesis would say again what the placement already says, so it does not make the text clearer. Nothing was changed.

## Small corrections and notes applied

- **~1a/C01 (2.8(b), the kernel step).** The claim "at most e_𝔭·f_𝔭 embeddings over 𝔭" now carries its reason, which shows that the count is exactly e_𝔭·f_𝔭:
  - Some x ∈ O_K has v_𝔭(x) = 1 and v_𝔮(x) = 0 at the other primes 𝔮 over p (Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`).
  - Then Π_ι |ι(x)| = |N(x)|_p = p^(−f_𝔭) (Mathlib `Ideal.absNorm_span_singleton`, `Ideal.natAbs_pow_inertiaDeg`).
  - So p^(−m/e_𝔭) = p^(−f_𝔭), where m is the number of embeddings over 𝔭.

  The three names were added to the 2.8 Needs line and given a bullet under "From Mathlib". All three were checked at the pin with `#check @…`.
- **~1a/N01 (Suggested.lean docstring).** `log 16 ^ (2 n_K)` → `log (16 ^ (2 n_K))`. This is the theorem's `Real.log ((16 : ℝ) ^ (2 * Module.finrank ℚ K))`. No other place writes this threshold ambiguously: the Summary says "2n·log 16".
- **~1b/C01 (part numbering).** The claim was verified at the open head of PressureLawsAndTaggedPackets:
  - Its Downstream consumers and its Scope and ownership name "the planned PressureLawsAndTaggedPacketsPartII" for the instances of the world rules, the tag rule, the pressure laws, harvest, rebates and Gaussian coupons.
  - The board targets of PressureLawsAndTaggedPacketsPartIII (§§5, 9: world rules, tag rule, WAPI) and PartIV (pressure laws, harvest, rebates, Gaussian coupons) carry these in the twelve-part numbering.

  One bullet was added under Boundaries saying this.
- **~1b/C02 (comparisons not in the contracts).** New contract lines, each "named …; not used":
  - ArithmeticTensorProductFormulaPartII §1.1 (ν_t with 2/t, named in item 8 of 3.12);
  - ArithmeticTensorProductFormulaPartII §7.4 (the one-row formula, named in item 5 of 3.12);
  - a new `### From TauCetiRoadmap.ConvexAnalysisAndDuality` with §3.2 (step 2 of the route of 2.9).

  **Same pattern elsewhere.** Four more sections were cited only in prose, each to tell two notions apart. They got the same kind of line:
  - PressureLawsAndTaggedPackets §1.9 (tickets, in 3.11);
  - PressureLawsAndTaggedPackets §2.10 (Engines(P, C), in the Conventions and the Boundaries);
  - ArithmeticTensorProductFormula §3.3 (the toll of a matrix, in the Conventions);
  - ArithmeticTensorPricesPartII §2.2 (the product formula for one geometric price, in the Boundaries).

  Every cited section was opened at its head or on main.
- **~1b/C03 (1.4, first route).** The route through AmenableGroups §9.7 is now "(b) and (c), first route". §9.7 is stated for every nonempty commutative semigroup. The same change was made in four more places:
  - the sentence after the Needs line;
  - the Status line, which now reads "(b) and (c) T1 given AmenableGroups §9.7 by the first route, and T1 by the second";
  - the Layer 1 Dependencies;
  - the AmenableGroups §9.7 contract line.
- **~1b/N02 (2.7, the Check *A constant round*).** The Check now says "with scores sc(t) bounded above for large t". The last condition on a card needs this when the play is sc(t_i).
- **~1b/N01.** Nothing to do now. At the port, the 1.4 Needs line can read "AmenableGroups §§9.2 and 9.7". The section check refuses that form while main lacks §9.7 (see the report of FIX-PKG~2).

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.8(b): m = e_𝔭·f_𝔭 embeddings over 𝔭 | ℚ(i), p = 2 (ramified), x = 1 + i; p = 3 (inert), x = 3; p = 5 (split), 𝔭 = (2 + i), x = 2 + i | p = 2: \|ι(1+i)\| = 2^(−1/2) at both ι, product 1/2 = \|N(1+i)\|_2 = 2^(−f) with f = 1, so m/2 = 1 and m = 2 = e·f. p = 3: \|ι(3)\| = 1/3 at both ι, product 1/9 = \|9\|_3 = 3^(−2), so m = 2 = 1·2. p = 5: in ℤ_5, i ≡ 3 gives 2 + 3 = 5, so \|ι(2+i)\| = 1/5; i ≡ 2 gives 4, a unit. Product 1/5 = \|5\|_5, so m = 1 = 1·1 | holds | reason added |
| 2.8(b): log N(𝔟) ≥ Σ_(v∈s) β(v), using the count | one 𝔭 with m_𝔭 ≤ e·f places, k > eβ(v)/log p; a β(v) < 0 | Σ_v β(v) < m_𝔭·k·log p/e ≤ f·k·log p = log N(𝔭^k). For β(v) < 0: k = 0 and the sum is < 0 = log N(𝔭⁰) | holds | none |
| 1.4(c) by the first route | positive integers; ∅; right-zero {u, w} | Positive integers: §9.7 applies (nonempty, commutative). δ_k(· + k) is 1 only at x = 0 ∉ M, so it is 0, and every invariant E has E(δ_k) = 0. ∅: excluded by `Nonempty` and by §9.7. {u, w}: not commutative, excluded. The extension by `LinearMap.exists_extend` keeps E(c) = c, monotonicity between bounded functions, and invariance on bounded f, since f(· + a) is bounded | holds | labels and status changed |
| 2.7: the constant-round card | sc(t) = t; sc(t) = −t; sc(t) = (−1)^t | t: the play t_i → ∞ along every representative, so not a card. −t: a card; eval = max(φ, −∞-limit) = φ. (−1)^t: a card; eval = max(φ, ±1) by the parity P selects. Other card conditions: \|1\| = 1 ≤ exp(t·bill/rate), since bill ≥ 0; log#X_t = 0; one class | needs the bound | condition added |
| Docstring threshold | n_K = 1 | log(16²) = log 256 ≈ 5.545177; (log 16)² ≈ 7.687248 | the two readings differ; the new text is the theorem's | fixed |
| Boundaries sentence | head of PressureLawsAndTaggedPackets, Downstream consumers and Scope; board targets of Parts III and IV | the base gives "planned Part II" = world rules, tag rule (2.1), pressure laws (2.5), harvest (2.6), rebates (2.7), Gaussian coupons (2.8). Part III §§5, 9 = world rules, tag rule, WAPI. Part IV = pressure laws, harvest, rebates, Gaussian coupons (§§2–3, 6, 7, 9) | true | added |
| Contract lines "not used" | the seven sections | each heading opened: ATPF II §1.1 "Gaussian scale mixtures, ν_t and Λ" (ρ_t = max(2/t, 0)·Σ…); §7.4 "The one-row formula"; ConvexAnalysisAndDuality §3.2 "Existence of subgradients and the max formula"; PLTP §1.9 "Setups, desks and tags" (ticket prices); §2.10 "Designs, gates and engines"; ATPF §3.3 "Scored prices, scored norms and tolls"; ATPP II §2.2 "Height inequality and upper price imply the product formula" | true | added |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8 | Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal` | pin | yes: CRT with prime powers at finitely many distinct primes | `#check` at the pin |
| 2.8 | Mathlib `Ideal.absNorm_span_singleton` | pin | yes: absNorm(span{r}) = \|norm_ℤ r\| | `#check` at the pin |
| 2.8 | Mathlib `Ideal.natAbs_pow_inertiaDeg` | pin | yes: \|p\|^f = absNorm P for prime P over p | `#check` at the pin |
| contracts (3.12) | ArithmeticTensorProductFormulaPartII §1.1 | open head | yes | named only |
| contracts (3.12) | ArithmeticTensorProductFormulaPartII §7.4 | open head | yes | named only |
| contracts (2.9) | ConvexAnalysisAndDuality §3.2 | main | yes | named only; the filed text lists it "compared in §9, not applied" |
| contracts (3.11) | PressureLawsAndTaggedPackets §1.9 | open head | yes | named only |
| contracts (Conventions, Boundaries) | PressureLawsAndTaggedPackets §2.10 | open head | yes | named only |
| contracts (Conventions) | ArithmeticTensorProductFormula §3.3 | open head | yes | named only |
| contracts (Boundaries) | ArithmeticTensorPricesPartII §2.2 | open head | yes | named only |

No `*Needs:*` line gained or lost a citation of another roadmap.

## Checks

- **Lean.** I ran `lake env lean packages/PressureLawsAndTaggedPacketsPartII/Suggested.lean` from the content checkout.
  - Result: exit 0, with four warnings "declaration uses `sorry`" (lines 60, 71, 105, 122) and nothing else.
  - Only the module docstring changed, so the elaborated types are those of `signatures.md`, and no binder is lost.
  - The three new Mathlib names were checked with `#check @…` in a scratch file at the pin.
  - No Lean name of this roadmap was added or removed.
- **Dependency check:** `depcheck: 95 roadmaps, 407 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)`
  - `sections: 0 finding(s) against d536f2fbd090 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Package additions:** `package_problems` returned `[]`. `additions.json`, `additions/` and `design/plan.json` are unchanged.
- **Citations (`roadmaps resolve`):** the only line is `AmenableGroups §9.7: AmenableGroups has no 9.7 (checked main)`. That is this package's own addition. No Lean names were found nowhere.
- **Gate failures listed in the brief:** none.

## For the maintainer

- **Names other roadmaps cite:** none changed. Section ids are unchanged.
- **Part numbering.** PressureLawsAndTaggedPackets (open head) still calls the world-rule, pressure-law and coupon instances "the planned PressureLawsAndTaggedPacketsPartII". This README now records the difference. When that roadmap is next revised, its Downstream consumers and Scope can point to PressureLawsAndTaggedPacketsPartIII and PartIV.
- **At the port:** the 1.4 Needs line can become "AmenableGroups §§9.2 and 9.7" (~1b/N01).
- **Ownership against open pull requests:** nothing new is owned by this change.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §4 Means | 1.4 | Same. Statement (a), (b) as filed. The filed status "(b) T1 given the addition" stands, and the first route is now also said to prove the added (c). |
| §8 Characters over places | 2.8 | (a) same. The filed Classification's clause "at most e_𝔭·f_𝔭 embeddings K → ℂ_p lying over 𝔭" is reworded in the route of (b) with its reason added. |
| §9 Product formula from modular prices | 2.9 | Same. The filed comparison citation "ConvexAnalysisAndDuality §3.2 (compared in §9, not applied)" now also stands under the supplier contracts. |
| §12 What the manuscript states | 3.12 | Same. Its citations of ArithmeticTensorProductFormulaPartII §1 and §7 (§§1.1 and 7.4 there) now stand under the supplier contracts. |

No row is `corrected:`.

## Beyond the filed text

- 2.8(b): the count of embeddings over a prime, and the three Mathlib names for it.
- The Boundaries bullet on the two groupings of the family's parts. It agrees with the filed Scope's twelve-part list.
- Contract lines for seven sections cited only in prose.
- 2.7: the bounded-scores condition in the Check *A constant round*.

## Doubts about the filed text

None new.
