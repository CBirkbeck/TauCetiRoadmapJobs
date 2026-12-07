# FIX-DESIGN-DefectOfValuedFields~5

Repair of the fifth round of the `DefectOfValuedFields` design, answering the review
`REV-DESIGN-DefectOfValuedFields~4` (one finding F01, one small correction C01, one format note N01).
Files changed: `packages/DefectOfValuedFields/design/README.md`, `packages/DefectOfValuedFields/design/plan.json`,
`packages/DefectOfValuedFields/sources.toml`.

## F01 (P2) — applied

Verified. KK09 Proposition 2.16 (KK09 lines 441–443) concludes `KP = LP` for every `K` that is
separable-algebraically closed in a separably tame `L` with `LP/KP` algebraic. Its proof (lines 444–446)
gets "`KP` perfect" from Proposition 2.14, which assumes a nontrivial place (line 412). The reviewer's
instances hold. (1) Trivially valued `K = 𝔽_p(t) ⊆ L = 𝔽_p(t^{1/p})`: `L ≅ 𝔽_p(s)` is a separably tame field
(trivially valued); `L/K` is purely inseparable, so `K` is relatively separable-algebraically closed; and
`κ_L/κ_K = L/K` is algebraic. But `κ_K ≠ κ_L`, of degree `p`.
(2) `𝔽_p(t)`, trivially valued, inside `𝔽_p(t)^{perf}((x^ℚ))`: this Hahn field is maximal and perfect,
hence tame. A finite `K(a)` inside it is trivially valued (its value group is torsion over `0`), so the
residue map embeds `K(a)` over `K` into `K^{perf}`, and `K(a)/K` is purely inseparable.
Then `κ_L/κ_K = K^{perf}/K`, which is infinite.

The correct general statement is that `κ_L/κ_K` is purely inseparable. Proof: `L` is henselian. A monic
lift `g ∈ O_K[X]` of a separable `ḡ` with a root in `κ_L` has a root in `L` by Hensel's lemma. That root is
separable algebraic over `K`, hence lies in `K`. So `κ_K` is separable-algebraically closed in `κ_L`.
Equality holds when the restricted valuation is nontrivial, since `κ_K` is then perfect by §6.3 (KK09
Proposition 2.14). The tame half (K16 Lemma 3.7) needs no change. A tame `L` is perfect, so a relatively
algebraically closed `K` is perfect too. In the trivially valued case `κ_K = K` is then perfect, and the
same Hensel argument gives `κ_K = κ_L`.

Changes:
- README §6.4: "the same with 'separably tame' … `Γ_K` then being pure" → an explicit separable
  statement whose conclusions are: `K` separably tame, `Γ_K` pure, `κ_L/κ_K` purely inseparable, and
  `κ_K = κ_L` when `V` is nontrivial. It adds a two-line route for the residue fields and notes the slip
  in KK09 Proposition 2.16.
- README §6.4 Checks: new negative control with both instances.
- plan.json target 6.4: statement, `hypotheses`, locator and a new `tests` entry.
- sources.toml KK09: `version_note` records the slip.

Pattern search. The reviewer already checked §§6.2, 6.3, 6.5, 6.6, 9.2 and 9.3. I also checked:
- The consumers of §6.4: §9.3's Needs, and the route through K19 §§5.5–5.6, which uses K16 Lemma 3.15 and
  K19 Lemma 5.9 only for "the subfield is separably tame". That conclusion holds in the trivially valued
  case as well, so no change was needed there.
- §5.4 (K19c Lemma 3.1, "relatively separable-algebraically closed"), which does not use residue equality.

The README cites K19 Lemma 5.9 nowhere. It states the same result as KK09 Proposition 2.16 and has the same
gap: instance (1) refutes its `Nv = Lv`. This is noted below for the maintainers.

## C01 (small correction) — applied

Verified. K19 Lemma 4.1 assumes rank 1 (K19 line 332), while Lemmas 4.6 and 4.7 do not (lines 669–686).
Propositions 4.8 and 4.9 (lines 688–690, 703–705), 5.2 and 5.3 (lines 736–737, 767–768) and Theorem 1.4
(line 126) do. Changes in README §9.2:
- "Let `K` have height one. Prove: if `K(x)/K` is immediate …" → "Prove: if `K` has height one and
  `K(x)/K` is immediate …".
- Before Lemmas 4.6–4.7: "In every height (as K19 states its Lemmas 4.6 and 4.7, without a height
  hypothesis)".
- Propositions 4.8–4.9 now say "for `K` of height one, …". Propositions 5.2, 5.3 and Theorem 1.4 already
  said "of height one".

plan.json target 9.2: the statement and hypothesis now mark the two lemmas as valid in every height. The
heading "The height-one case" is unchanged, because its theorems are height-one theorems.

## N01 (format note) — applied

Verified. K2SymbolsBrauer §10.27 on main assumes that the integral closure is a finite module,
"equivalently `Σ_{w|v} e_w f_w = [E : F]`", and does not use the word "defectless". EtaleCohomologyFoundations
§F.0.A1 does use "defectless". In README §2.6 the sentence now reads: the "defectless" hypothesis of
§F.0.A1, and the hypothesis of §10.27 (the integral closure of the valuation ring in `E` is finite,
equivalently `Σ e_w f_w = [E : F]`), are "defectless in `E`". plan.json target 2.6 was changed to match.

## Checks run

**Dependency check** (command of the brief), output:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. No supplier was added, and no notion moved between roadmaps.

**Suggested.lean.** This is a design: there is no `Suggested.lean` in the package, so nothing was
elaborated and no `#check` comparison was possible. The README names no new Lean declaration.

**plan.json format.** The file was rewritten as `json.dumps(…, ensure_ascii=False, indent=1)` with no
trailing newline (the same format, checked by round trip before the edit). The diff touches only targets
2.6, 6.4 and 9.2.

**Sources.** No new source was needed. KK09, K16 and K19 were reread from the cached extractions at the
lines cited above. No `needs-references.toml` was written.

**Ownership.** No new construction was introduced. All edits are to statements this roadmap already owns.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §6.4 separable form, before the repair | trivially valued `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})` | hypotheses hold; `κ_K = 𝔽_p(t)`, `κ_L = 𝔽_p(t^{1/p})`, `[κ_L : κ_K] = p` | `κ_K = κ_L` false | hypothesis added (F01) |
| §6.4 separable form, repaired, trivial `V` | same; `𝔽_p(t)` in `𝔽_p(t)^{perf}((x^ℚ))` | `K` separably tame (trivially valued); `Γ_K = 0` pure in `0`, resp. in `ℚ` (`ℚ/0` torsion-free); `κ_L/κ_K` purely inseparable of degree `p`, resp. `K^{perf}/K` (infinite) | holds | Check added |
| §6.4 separable form, repaired, nontrivial `V`, char 0 | `L = ℂ_p`, `K = ℚ̄` (relative algebraic closure of `ℚ`) | `Γ_K = ℚ = Γ_L`, `κ_K = 𝔽̄_p = κ_L`, `K` algebraically closed hence separably tame | holds | none |
| §6.4 separable form, repaired, nontrivial `V`, char `p` | `L` the completion of `𝔽_p((t))ˢ` (algebraically closed), `K = 𝔽_p((t))ˢ` | `K` separably closed, so relatively separable-algebraically closed and separably tame; `Γ_K = ℚ = Γ_L` (`Xᵖ − X − t⁻¹` gives `−1/p`, and so on); `κ_K = 𝔽̄_p = κ_L` | holds | none |
| §6.4 residue-field route (Hensel) | `K = 𝔽_p(t) ⊆ 𝔽_p(t^{1/p})`; `ḡ = X − ā` with `ā ∈ κ_K` | the separable closure of `κ_K` in `κ_L = 𝔽_p(t^{1/p})` is `𝔽_p(t)` (the extension is purely inseparable); a separable `ḡ` lifts to a separable `g`, with discriminant a unit | holds | none |
| §6.4 tame form (unchanged) | trivially valued perfect `L`, `K` relatively algebraically closed, `L/K` algebraic | `K = L`, so `κ_K = κ_L` | holds | none |
| §6.4 tame form, trivial `V` on `K`, nontrivial on `L` | `𝔽_p(t)` in `𝔽_p(t)^{perf}((x^ℚ))` | `t^{1/p}` lies in `L`, so `K` is not relatively algebraically closed: the hypothesis fails and nothing is claimed | consistent | none |
| §9.2, Lemmas 4.6–4.7 in every height | K19 lines 669–686 (no rank) against lines 332, 688, 703, 736, 767, 126 (rank 1) | 2 statements without rank, 6 with rank 1 | README matches the source | C01 |
| §9.2, Propositions 4.8–4.9 | `ℂ_p` (height one, char 0, `p > 1`) | algebraically closed, so separable-algebraically maximal (K19 line 709) | holds; the Check is unchanged | height made explicit |
| §2.6, K2SymbolsBrauer §10.27 | `ℚ(i)/ℚ` at `5`; `F = 𝔽_p(t, sᵖ) ⊂ E = 𝔽_p(t, s)` valued inside `𝔽_p((t))`, with `s ∈ 𝔽_p[[t]]` transcendental over `𝔽_p(t)` (the instance of §7.1) | `Σ e f = 1·1 + 1·1 = 2 = [E : F]`, integral closure finite; `E/F` immediate and purely inseparable, `Σ e f = 1 < p = [E : F]`, integral closure not finite | the equivalence and the scope "separable `E`" hold | N01 wording |

## For the maintainer

- **Source issues.** KK09 Proposition 2.16 and K19 Lemma 5.9 (the same result, with proof via K16
  Lemmas 3.13 and 3.15) both claim equal residue fields for a separable-algebraically closed subfield of a
  separably tame field. Neither assumes the valuation nontrivial on the subfield, and
  `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})` (trivially valued) refutes both.
- **Related gap, not used here.** K16 Lemma 3.13's density clause ("`K` is dense in `K^{1/p∞}`") fails
  for trivially valued imperfect `K`. The README does not cite it.
- **Recorded in the manifest.** The design's correction is recorded in the KK09 `version_note`.
- **Names for other roadmaps.** No name, layer or section id changed. Other roadmaps cite nothing of this
  design.
