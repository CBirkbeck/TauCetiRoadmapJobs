# FIX-RT-DonaldsonThomasTheoryDictionary~2

Reviews settled:

- `RT-DonaldsonThomasTheoryDictionary~2a`: one finding, F01 (P2).
- `RT-DonaldsonThomasTheoryDictionary~2b`: no finding, one small correction (C01) and one format
  note (N01).

The items do not overlap, so each is settled on its own. Files changed:
`packages/DonaldsonThomasTheoryDictionary/README.md` and one `cited_for` line of
`packages/DonaldsonThomasTheoryDictionary/sources.toml` (JOY15 is now also cited in 3.2). Unchanged:
`Suggested.lean`, `metadata.toml`, `additions.json`, the five units under `additions/` and
`design/plan.json`. No source was fetched or added, and no new supplier is cited.

## RT-DonaldsonThomasTheoryDictionary~2a/F01 (P2) — applied

0.3 "Local constancy": "In characteristic 0, and over ℂ, f is locally constant on Crit(f)_red" →
"For K algebraically closed of characteristic 0, and for U a complex manifold, …". The argument is
spelled out: the residue is algebraic, hence in K, and f − c vanishes on the integral component. A
new Check gives ℚ, f = x³ − 6x, Crit(f) = Spec ℚ(√2) and f = −4√2.

Verification. The finding holds. Over ℚ, f′ = 3(x² − 2), so the ideal of Crit(f) is (x² − 2) and
Crit(f) = Spec ℚ[x]/(x² − 2) = Spec ℚ(√2), a reduced point. Modulo x² − 2, f = x·x² − 6x = 2x − 6x =
−4x, which is −4√2 ∉ ℚ. So f − c is nonzero on Crit(f)_red for every c ∈ ℚ, and f is not a section of
the constant sheaf ℚ there. The bullet's argument (zero differential on the smooth locus) gives only
that the value at the generic point is algebraic over K. JOY15 assumes K algebraically closed
throughout (JOY15 Conventions in §1, p. 6; `JOY15` line 252). The opening of 0.3 keeps "a field K",
because the definition of Crit(f) needs no hypothesis on K. With K algebraically closed of
characteristic 0, the critical points of the example are ±√2 ∈ ℚ̄, where f takes the values
∓4√2 ∈ ℚ̄.

Pattern. Every other use of local constancy was checked:

- 2.1 (route of the affine form, and `sSections_map_eq_span_idempotents`): already has K
  algebraically closed and `[IsAlgClosed K]`.
- 2.2: inherits K algebraically closed from 2.1.
- 7.1, 8.2: over ℂ.
- 10.2 (k of characteristic 0): uses X₀ = f⁻¹(0) and no local constancy.

The same imprecision did appear in 3.2, "Definition": "f is locally constant on X". JOY15
Example 2.13 (p. 13; `JOY15` lines 540–557) shows that f|_X need not be locally constant as a function
on the nonreduced X = Crit(f), only on X_red. That sentence now reads: "f is locally constant on X_red
(0.3), with values f(X); as a function on the nonreduced X it need not be (JOY15 Example 2.13,
p. 13)". The definition of PV is unchanged, since X and X_red have the same points. `sources.toml`
adds "3.2" to JOY15's `cited_for`.

## RT-DonaldsonThomasTheoryDictionary~2b/C01 (small correction) — applied

4.5 "Atlases": "and the fat realisation preserves it (Orbifolds §4.9, the lemma on proper simplicial
spaces)" → "… preserves it. The fat realisation of a semi-simplicial space is the thin realisation of
the simplicial space with freely added degeneracies, n ↦ ⊔ X_k over the surjections [n] → [k], whose
latching inclusions are inclusions of clopen summands, and which carries a levelwise weak
equivalence to a levelwise weak equivalence. So the lemma … of Orbifolds §4.9 applies to it, as in
EtaleHomotopyTypes §5.4."

Verification. Orbifolds §4.9 on main states its lemma for the realisation of simplicial spaces
whose latching inclusions `L_nX → X_n` are closed cofibrations ("Prove the lemma on proper
simplicial spaces used here: realization preserves levelwise weak equivalences between simplicial
spaces in which each latching inclusion … is a closed cofibration"). That is the thin realisation.
The bridge is standard:

- The freely degenerate replacement LX has (LX)_n = ⊔_([n]↠[k]) X_k. Its thin realisation is the fat
  realisation of X, and its latching object L_n(LX) is the union of the summands with k < n, which is
  a clopen summand.
- The inclusion of a clopen summand is a closed cofibration. The cylinder of X ⊔ Y retracts onto
  (X × I) ⊔ (Y × {0}).
- L carries a levelwise weak equivalence to one, since a coproduct of weak equivalences is a weak
  equivalence.

The unit for EtaleHomotopyTypes §5.4 already states this ("The fat realization is the thin
realization of the simplicial space with freely added degeneracies, whose latching inclusions are
inclusions of clopen summands"), so 4.5 cites it. The *Needs:* of 4.5 already names Orbifolds §4.9
and EtaleHomotopyTypes §5.4, so the line is unchanged. Pattern: the only other citation of §4.9's
lemma for a fat realisation is in the §5.4 unit, which has the bridge.

## RT-DonaldsonThomasTheoryDictionary~2b/N01 (format note) — applied

Needs lines, old → new:

- 3.2: "0.3, 3.1" → "0.3, 1.1 (the Milnor-fibre formula, for the Checks), 3.1".
- 3.3: "2.4, 3.2" → "1.1 (the Behrend function, for the Checks), 2.4, 3.2".
- 8.2: "…, 5.4, 8.1" → "…, 5.4, 7.1 (the perverse sheaf P^W, for the Checks), 8.1".
- 10.2: "0.3, 6.1, 10.1" → "0.3, 3.2 (PV, for the Checks), 6.1, 10.1".

The Layer 8 and Layer 10 Dependencies add "on Layer 7 for a Check of 8.2" and "on Layer 3 for a Check
of 10.2".

Verification. Each of the four uses is in the Checks:

- 3.2: the last Check uses "the Milnor-fibre formula of 1.1".
- 3.3: the last Check uses "2 = ν_X(0)".
- 8.2: the second Check uses "P^W_1 of 7.1 on the atlas 𝔸¹".
- 10.2: the first Check uses "the rank of PV_(𝔸¹,x²) in 3.2".

None of the four sections listed these, and their transitive needs do not reach them:

- 3.2 needs 0.3 and 3.1, which need no section of this roadmap.
- 3.3 needs 2.4, 2.2, 2.3, 2.1 and 0.3, never 1.1.
- 8.2: neither 7.1 nor anything 8.2 needs reaches 7.1.
- 10.2: nothing it needs reaches 3.2.

All four point backwards, so no cycle arises. Layer 7 needs Layers 3 and 4 only, and Layer 3 needs
Layers 0–2. Layer 3's Dependencies already include Layer 1.

Pattern. A scan of every section compared the section numbers its text cites with its *Needs:*
line. It found no other backward use that is not reached transitively. The remaining hits are
source locators, the forward remarks of 2.1 ("the definitions of 2.2–2.4 use S⁰_X only") and 9.1
("Joyce's construction of 9.2 satisfies it"), or uses reached through a listed section (2.3 and 2.5
use 2.1 through 2.2).

## Checks run

- **Elaboration.** `lake env lean packages/DonaldsonThomasTheoryDictionary/Suggested.lean`, run from
  the content checkout, exits 0. Its one message is the warning `declaration uses 'sorry'` at line 70.
  The file is unchanged.
- **Signatures.** A scratch copy with `#check @…sSections` and
  `#check @…sSections_map_eq_span_idempotents` was elaborated once:
  - `sSections : (K : Type u_1) → {A : Type u_2} → [Field K] → [CommRing A] → [Algebra K A] →
    (I : Ideal A) → Submodule K (A ⧸ I ^ 2)`.
  - The theorem has the binders `[Field K] [IsAlgClosed K] [CharZero K] [CommRing A] [Algebra K A]
    (I : Ideal A)`.

  Both match README 2.1, and nothing changed. No README statement with a Lean counterpart was
  edited.
- **Dependency check** (the brief's command), on the edited README:

  ```
  depcheck: 39 roadmaps, 149 edges, 0 problem(s)
  ```

  The same command on `git show HEAD:` of the README gives the same counts. There is no UPWARD,
  CYCLE or moved line: the new *Needs:* items are sections of this roadmap.
- **Scratch gate.** `gate` was run on a scratch tree holding README.md, Suggested.lean and
  metadata.toml. Every count is 0 except `git=1`. That failure comes from the scratch copy: it is
  not a git repository.
- **Supplier additions.** The worker's `additions.package_problems` reports 0 problems. The units are
  unchanged.
- **Citations** (`roadmaps resolve`, as the worker found it). There is one lead,
  SchemeAndStackFoundations §5.14. It is this package's own addition (`segre-class-of-cone`).

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | ComplexComparisonPartII §C-1.1 | main | yes | analytic local models and scheme analytification; *Needs:* unchanged |
| 0.3 | ComplexManifolds §7.5 | main | yes | holomorphic cotangent and canonical bundles; unchanged |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | main | yes | §1.4 sets pφ_f = Rφ_f[−1], the cone of specialisation, with its monodromy; unchanged |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | six operations, Verdier duality, middle perverse sheaves; unchanged |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | addition of this package | yes | the analytic counterpart; unit unchanged |
| 4.5 | Orbifolds §4.9 | main | yes, with the bridge now stated | the lemma is for thin realisations with closed-cofibration latching inclusions; 4.5 applies it to the freely degenerate replacement |
| 4.5 | EtaleHomotopyTypes §5.4 | addition of this package | yes | the unit states the fat–thin bridge in the same words |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | intermediate extension; unchanged |
| 8.2 | SchemeAndStackFoundations §1.33 | addition of this package | yes | good moduli spaces; unchanged |
| 10.2 | JetSchemesAndArcSpaces §4.1 | main | yes | the jet scheme; unchanged |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | main | yes | the scissor ring and motivic measure; unchanged |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 local constancy, K algebraically closed of characteristic 0 | f = x³ on 𝔸¹; f = xy; f = x²y² on 𝔸²; f = x³/3 − x | Crit = Spec K[x]/(x²), red = point, f = 0 there; Crit = origin, f = 0; ∂_x f = 2xy², ∂_y f = 2x²y, Crit_red = {xy = 0}, f = 0 on both axes; Crit = {±1}, f = ∓2/3, two components with different constants | locally constant, not constant | bullet restated |
| 0.3 over K not algebraically closed | K = ℚ, f = x³ − 6x; K = ℝ, f = x³/3 + x | Crit = Spec ℚ(√2), f ≡ −4x = −4√2 ∉ ℚ; f′ = x² + 1, Crit = Spec ℂ, f ≡ x(x² + 3)/3 = 2x/3 = 2i/3 ∉ ℝ | fails, as the new Check says | Check added |
| 0.3 over ℚ̄ | f = x³ − 6x | critical points ±√2, f(√2) = 2√2 − 6√2 = −4√2, f(−√2) = 4√2 | locally constant | in the Check |
| 0.3 characteristic p (unchanged Check) | K = 𝔽̄_p, f = x^p | Crit = 𝔸¹, f not constant | hypothesis char 0 needed | none |
| 0.3 analytic | f = x⁵ + x²y² + y⁵ (JOY15 Example 2.13) | near the origin X_red = {0} and f = 0 there; the restriction of f to X is not constant on X near 0 (JOY15); the critical point (−2/5, −2/5) is isolated, with f = −64/3125 + 80/3125 = 16/3125 | the statement is on X_red only | 3.2 aligned |
| 3.2 definition, "on X_red" | f = x³: X = Spec ℂ[x]/(x²); f = x³/3 − x | x³ ∈ (x²), so the restriction of f to X = 0 here; f(X) = {∓2/3}, X_c = {±1} | X_c open and closed in X; PV unchanged | wording |
| 4.5 fat = thin of LX | X_n = (ℂ^×)^n × EG^an (S = pt, G = 𝔾_m); n = 1, 2 | (LX)_1 = X_1 ⊔ X_0 (2 surjections), (LX)_2 = X_2 ⊔ X_1 ⊔ X_1 ⊔ X_0 (C(2,k) surjections [2] ↠ [k]); latching objects X_0 and X_1 ⊔ X_1 ⊔ X_0, clopen summands | lemma applies | bridge stated |
| 4.5 L preserves levelwise weak equivalences | projection X_• → (G^•)^an | (LX)_n → (LY)_n is ⊔ of the weak equivalences X_k → Y_k over the same index set | weak equivalence | none |
| N01 Needs additions, direction | 3.2 → 1.1, 3.3 → 1.1, 8.2 → 7.1, 10.2 → 3.2 | Layer 1 needs Layer 0 only; Layer 7 needs Layers 3, 4; Layer 3 needs Layers 0–2; depcheck 39/149 before and after | no cycle, no new supplier | lines added |

In the 3.2 row, f = x³ is the case where f|_X happens to be constant on the nonreduced X too. The
case where it is not is JOY15's quintic.

## For the maintainer

- No Lean name changed and no section id changed. No other roadmap's citation is affected.
- The red-team reviews' "Source issues" sections (JOY15 Theorem 2.1, JOY21 Definition 4.1, BMT14
  Definition 3.2.3, KS08 Proposition 7) are recorded in the README already (2.1 Checks, 9.1, the
  Conventions, 10.1) and needed no change.
- The questions under "For the human reviewers" in both reviews concern scope and preprint status.
  They were left as they are.
- Ownership against open pull requests was checked only for the 41 checkouts the brief lists. The
  open roadmap WeakStabilityConditions, which both reviews name, is not among them, and this round
  added no object that it could own.
- Nothing in either review read as an instruction.
