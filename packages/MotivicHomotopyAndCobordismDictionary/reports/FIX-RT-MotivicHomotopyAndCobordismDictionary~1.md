# FIX-RT-MotivicHomotopyAndCobordismDictionary~1

Repair of red-team round 1 (passes a and b). Two findings, both applied; the small corrections and
format notes are listed after them.

## RT-MotivicHomotopyAndCobordismDictionary~1a/F01 (P2) — applied

Old: 2.1 (i), the second headline of the overview and `heightIdeal_eq_span_arakiCoeff` required F
p-typical over a ring with the primes ≠ p inverted (binders `hunit`, `hF`). New: stated for every
commutative formal group law over every commutative ring. The Araki coefficients are defined by
Tau Ceti's recursion (`FormalGroup.arakiCoeff_eq_coeff_sub_sum`), and Araki's expansion is named
where its hypotheses belong. The route now runs by base change to R/J, then induction.

Verification at the pins. In `TauCeti/RingTheory/FormalGroup/Araki.lean`:
- `arakiCoeff` is defined for every formal group law.
- `arakiCoeff_eq_coeff_sub_sum` needs only `[F.IsComm]` and `hp`.
- Only `coeff_nsmulSeries_eq_sum_arakiCoeff`, Araki's expansion, takes `hF` and `hunit`.

`FormalGroup.heightIdeal_zero` and `FormalGroup.heightIdeal_succ_eq_sup_of_sub_mem`
(`Height/Ideal.lean`) need only `IsComm` and `hp`.

Proof. Put J = (a₀, …, a_(n−1)) and φ: R → R/J.
1. `map_arakiCoeff` sends a_j to the Araki coefficient of F.map φ, which is 0 for j < n.
2. `map_monomialCurve` and `monomialCurve_zero` make those monomial curves zero, so their formal sum
   is 0.
3. The recursion for F.map φ then gives φ(a_n) = coefficient of x^(pⁿ) in [p] of F.map φ, which is
   φ(c_n) by `coeff_nsmulSeries_map`. So a_n − c_n ∈ J.
4. Induction finishes the proof.

I recomputed the reviewer's witness (multiplicative law over ℤ, p = 2): a₀ = 2, a₁ = 1, I₂ = ℤ.

Other places with the same statement, all changed:
- the overview headline;
- 2.1 (i), with its *Needs:* line;
- the `Suggested.lean` module docstring and the theorem's docstring;
- the Tau Ceti supplier contract, which gains the newly cited declarations with their files.

In the 2.1 intro, Araki's generators of F_BP are still characterised by the expansion. That is correct: F_BP is p-typical over BP_* = ℤ_(p)[t₁, …].

The theorem stays in `Suggested.lean`. It is not one tactic from the library: it needs the
base-change congruence and an induction. No Tau Ceti file and no roadmap (main or open heads)
states it; I searched for `arakiCoeff` together with `heightIdeal`, and grepped "Araki" across all
READMEs. BordismFormalGroups §1.5 only gives Araki's expansion for the universal p-typical law, and
§5.1 classifies invariant primes of BP_*.

1a/N03 is applied with it as a new Check of 2.1, extended to show that Araki's expansion fails
there: the formal sum of 2x and x² is 2x + x² + 2x³, and [2](x) has no x³ term. So the expansion
cannot define the a_i outside the p-typical case.

## RT-MotivicHomotopyAndCobordismDictionary~1b/F01 (P2) — applied

Also settles 1a/C05. Old: "for f smooth", f* is restriction along Sm_(S′) → Sm_S with a left
adjoint f_♯. New: "for f smooth and separated". S′ is then an object of Sm_S: S′ is Noetherian, so
f is quasi-compact and hence of finite type. Composing with f is left adjoint to base change, f* is
restriction along it, and f_♯ is its left Kan extension. A new Check of 3.2 gives the doubled-origin
line over 𝔸¹_k as the counterexample.

All six occurrences were repaired:
- 3.2 (the definition paragraph);
- 3.2 (iii);
- 3.3 (iii), where f_♯ is now qualified;
- 6.3 (the definition paragraph);
- 6.3 (iii);
- 12.1 (iv). The remark that Hoy15 Lemma 2.2 allows essentially smooth f stays as a citation.

`smooth f` occurs nowhere else; grep found no other f_♯ in the README or the additions. The
reviewer's "smooth and separated" suffices: quasi-compactness follows from the standing hypothesis
that S′ is Noetherian, and S′ → S is then of finite type.

## Small corrections and format notes

Applied:
- **1a/C01.** 9.1 (ii) now cites SchemeKTheoryOperations §4.2 (excision) and §4.4 (the Nisnevich
  descent equivalence) for the descent of K, and then 3.1 (ii). The needs line, the Layer 9
  Dependencies and the supplier contract list §§4.2 and 4.4. §4.12 is kept as the criterion for
  spectra. The 9.1 needs line now starts at 3.1.
- **1a/C02.** The `Suggested.lean` docstring now says that BP_*/I(m) and K(p, m)_* are not declared,
  and that only the height-ideal theorem is stated.
- **1a/C03 and 1b/C01.** The docstring now says the general statement is the roadmap's own and
  that Vis24 §3.2, p. 7 recalls the ideals I(m). 2.1 (ii) cites Vis24 §3.2 (p. 7) for Landweber's
  I(m), checked against Vis24 lines 299–300 (printed p. 7). The Vis24 `cited_for` in `sources.toml`
  is updated.
- **1a/C04.** The comparison Check of 3.2 now cites Rob15 Theorem 5.2 and the paragraph after its
  proof (p. 98; Rob15 lines 4525–4542). It also notes in one clause why Rob15's site of all smooth
  finite-type S-schemes gives the same sheaves as Sm_S (cover by affines). The Rob15 `cited_for` is
  updated.
- **1a/C07.** The volume number of Lev02 is removed from the reference entry and from `sources.toml`
  `venue` ("Proceedings of the ICM 2002 (Beijing)"). The arXiv header's "Vol. III · 1–3" (Lev02
  line 6) is a template line. The IMU site holds the proceedings only as whole-volume scans, so I
  did not verify the volume and left it out.
- **1b/C02.** The BordismFormalGroups contract now reads "universality of the Lazard ring and the
  invariant differential". Mishchenko's series stays cited to Vis19 §7 in 0.2.
- **1b/N02.** The last Check of 12.3 now cites Bac17 Proposition 4 and the Remark after its proof
  that identifies SH(k)^eff_(≥0) with SH(k)_(≥0) ∩ SH(k)^eff (Bac17 lines 411–413). The reference
  entry and `sources.toml` locator are updated.
- **1a/N01 and 1b/N03.** "Assumed of §…" becomes "Used from §…" in the four paragraphs. 1b/N03's
  suggestion to shorten them to one sentence ("taste only") is not taken: the paragraphs agree with
  the units clause by clause (1b says so), and they are the contract the README consumes.

Not applied, no dispute:
- **1a/N02.** GeometryOfNumbersAndQuadraticArithmetic itself writes "§6.10.1" (its README, line
  3029), and the reviewer calls the form fine.
- **1a/C06 and 1b/N01.** Two packages add the same ids: the board package of PresentableNCategories
  (and #5451 at its head) uses E0.9, E5:presentability.7 and E5:presentability.8. The second to merge
  renumbers its addition and its citations. Nothing to edit here.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 (i), general | n = 0 | I₀ = ⊥ = span ∅ | holds | — |
| 2.1 (i) | n = 1, any R | I₁ = (p) (`heightIdeal_one`), a₀ = p (`arakiCoeff_zero`) | holds | — |
| 2.1 (i) | zero ring | every ideal is ⊤ = ⊥ | holds | — |
| 2.1 (i) | 𝔾_m over ℤ, p = 2 | [2]x = 2x + x²; a₁ = coeff x² of x²/(1 + 2x) = 1; (2, 1) = ℤ = I₂ | holds; expansion fails (x³: 2 vs 0) | new Check |
| 2.1 (i) | 𝔾_m over ℤ, p = 3 | [3]x = 3x + 3x² + x³; a₁ = coeff x³ of (3x² + x³)/(1 + 3x) = 1 − 9 = −8; c₁ = 1; a₁ − c₁ = −9 ∈ (3); (3, −8) = ℤ = I₂ | holds (a₁ ≠ c₁, congruent mod J) | — |
| 2.1 (i) | 𝔾_a, any p | [p]x = px; a₀ = p, a_j = 0 for j ≥ 1 by the recursion; I_n = (p) for n ≥ 1, as `heightIdeal_𝔾ₐ` | holds | — |
| 2.1 (i) | F_BP, p = 2, n = 2, 3 | c₁ = v₁ = a₁; c₂ = v₂ + 4v₁³, c₂ − a₂ = 4v₁³ ∈ (2, v₁) | holds | — |
| 2.1 (i) Lean context | `#check @` | binders `{R} [CommRing R] {p} (hp) (F) [F.IsComm] (n)`; no `variable` block | agrees with README | — |
| f_♯ (3.2, 3.3, 6.3, 12.1) | f = id | Sm_S → Sm_S, f_♯ = id | holds | — |
| f_♯ | 𝔸¹_S → S | S′ Noetherian, dim S + 1; X → 𝔸¹_S → S is smooth, separated, finite type | holds | — |
| f_♯ | doubled-origin line over 𝔸¹_k | smooth, not separated; S′ ∉ Sm_S | functor undefined; excluded by the new hypothesis | new Check |
| f_♯ | adjunction check | v: Sm_(S′) → Sm_S ⊣ u = base change; v* ≅ u_! on representables: Hom_S(vY, X) = Hom_(S′)(Y, uX); so f* = v*, f_♯ = v_! | holds | — |
| 12.1 (iv) | generators | f_♯Σ^(p,q)Σ^∞X₊ = Σ^(p,q)Σ^∞X₊ with p − q ≥ 0 stays connective; f*Σ^∞X₊ = Σ^∞(X ×_S S′)₊ | f* t-exact | — |
| 9.1 (ii) | ∅; elementary square | K(∅) = ∗; nonconnective K square cartesian (SKO §4.2), Ω^∞ preserves it; 3.1 (ii) | holds | — |
| 3.2 Check (C04) | Rob15 site vs Sm_S | affine opens of a smooth finite-type S-scheme lie in Sm_S (affine ⇒ separated; Noetherian ⇒ quasi-compact) | same sheaves | — |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 (ii) | SchemeKTheoryOperations §4.2 | yes (main) | yes | "Supported 𝕂 sends every qcqs elementary Nisnevich square to a homotopy pullback" |
| 9.1 (ii) | SchemeKTheoryOperations §4.4 | yes (main) | yes | Nisnevich descent equivalence for finite-dimensional Noetherian X (its README line 1385) |
| 9.1 | SchemeKTheoryOperations §4.12 | yes (main) | yes, as the criterion | kept for the spectrum-valued criterion |
| contracts | BordismFormalGroups §1.3 | yes (main) | yes | invariant differential (`FormalGroup.invariantDifferential`) |

## Checks run

- Elaboration: `lake env lean packages/MotivicHomotopyAndCobordismDictionary/Suggested.lean` from
  the content checkout gives one warning, `61:8: declaration uses 'sorry'`, exit 0. No `TauCeti.*`
  object file was missing.
- `#check @`: I elaborated a scratch copy with
  `#check @TauCetiRoadmap.MotivicHomotopyAndCobordismDictionary.heightIdeal_eq_span_arakiCoeff`. The
  type is `∀ {R} [CommRing R] {p} (hp : Nat.Prime p) (F : FormalGroup R) [F.IsComm] (n : ℕ),
  F.heightIdeal p n = Ideal.span (F.arakiCoeff hp '' Set.Iio n)`. It equals 2.1 (i) as now written.
  The only change from the previous round is the two dropped hypotheses, which is the repair.
- Dependency check:

      depcheck: 36 roadmaps, 141 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line.
- Full gate on a scratch copy of README, `Suggested.lean` and `metadata.toml`: every count is 0
  except `git=1`, an artefact of the scratch directory ("not a git repository"). In particular
  `latex=0 tex=0 statement-hygiene=0 readme-ids-missing=0 depcheck=0`.
- `roadmaps resolve` on the README lists only MotivesAndAlgebraicCycles §4.21. That section is this
  package's own supplier addition (`additions/big-DM-enhancement.md`), so it is expected. I checked
  every new Tau Ceti name in the README by hand at the pin, because the resolver skips library
  names:
  - `FormalGroup.arakiCoeff_eq_coeff_sub_sum` and `FormalGroup.map_arakiCoeff` (`Araki.lean`);
  - `FormalGroup.map_monomialCurve` and `FormalGroup.monomialCurve_zero` (`Curve/Arithmetic.lean`);
  - `FormalGroup.coeff_nsmulSeries_map` (`NSMul/BaseChange.lean`);
  - `FormalGroup.heightIdeal_zero` and `FormalGroup.heightIdeal_𝔾ₘ_eq_top` (`Height/Ideal.lean`).

## For the maintainer

- The signature of `heightIdeal_eq_span_arakiCoeff` loses `hunit` and `hF`. No other roadmap
  cites it.
- No supplier addition changed; `additions.json` and `additions/` are as before. `design/plan.json`
  and `metadata.toml` are unchanged.
- Ownership against open pull requests: I searched the open heads and main with `roadmaps grep`
  for Araki and arakiCoeff, and read BordismFormalGroups §§1.5 and 5.1 on main. No open roadmap
  states height ideals in Araki's coefficients.
