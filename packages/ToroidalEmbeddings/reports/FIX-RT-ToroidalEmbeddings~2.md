# FIX-RT-ToroidalEmbeddings~2: red-team round 2 repaired

Three findings (two reviews), all in 9.2 and all P2: the two reports of the snc Check are one
finding and are settled together. All three are right and applied. The two small corrections and
the three format notes are true and applied (listed after the findings). Only `README.md` changed;
`Suggested.lean`, `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged.

## RT-ToroidalEmbeddings~2a/F01, RT-ToroidalEmbeddings~2b/F01 (P2) — applied

Verified. Over an imperfect k, `D = V(t^p − a) ⊆ A¹_k` (`a ∉ k^p`) is one point with residue field
`L = k(a^{1/p})`, uniformizer `t^p − a`: snc in the sense of SchemeAndStackFoundations §4.17 (regular
strata), and a toroidal scheme by 2.3 (a). It is not log smooth over k (`d(t^p − a) = 0`, so
`dlog(t^p − a)` is nonzero and `(t^p − a)`-torsion in `Ω¹_log`), and has no étale chart: the image of
a point over D in a toric curve is a k-rational orbit, so its residue field, containing L, would be
separable over k.

Change, second Check of 9.2: "a simple normal crossings divisor … is a simple toroidal embedding
over k" → local equations with independent differentials in `Ω¹_{X/k} ⊗ k(x)` give one, via a chart
to `A^r_k × G_m^{n−r}`; over perfect k these are the §4.17 snc divisors; the imperfect pair is the
negative control. Layer 9 Examples qualified likewise; SchemeAndStackFoundations §4.17 added to the
*Needs:* of 9.2.

## RT-ToroidalEmbeddings~2b/F02 (P2) — applied

Verified. Abramovich–Denef–Karu §2.2 call `U ⊆ X` over k toroidal when `U_k̄ ⊆ X_k̄` is, and strict
when the components of `X ∖ U` are normal (adk2013 lines 119–126; §2.1, lines 103–106). Denef says
his material up to 2.5 holds over any field (denef2013 lines 35–37; Proposition 2.1, lines 46–52).
For `A¹_k ∖ V(t^p − a) ⊆ A¹_k` the base change is `A¹_k̄` minus one point and the boundary is a normal
point, so this is a strict toroidal embedding in their sense. It has no étale chart at x (F01 above).

Change, third statement of 9.2: "over any field k" → "over a perfect field k" (gloss: "normal
boundary components"), also derived from 9.1, the Zariski criterion of 3.1 and the two statements
above (`X_k̄ → X` a limit of finite étale covers); added "Denef states this over any field" with the
imperfect counterexample. *Needs:* of 9.2 gains 3.1 and 9.1 (9.1 was used, unlisted).

## Small corrections and format notes applied

- **2a/C01.** The two Checks that call `s ↦ s^p` toroidal in the sense of Abramovich–Karu,
  Definition 1.2: that paper works over an algebraically closed field of characteristic 0
  (abramovich-karu2000 line 10). Both Checks (7.1, second; 9.3, first) now say the map satisfies the
  condition of that definition read verbatim in characteristic p. The mathematics is unchanged.
- **2a/N01.** 1.2: "factors through `Spec ℤ[P_τ] → A_P`" and "lifts to `A_{P,Φ}`" now say "as a morphism
  of log schemes". The second Check now says that the underlying point of the log point lifts to
  either chart as a morphism of schemes, while the log lift exists in one chart only. 4.2 and 5.2
  need nothing: there a lift of schemes is unique because the open part is dense in a reduced
  source.
- **2a/N02.** *Needs:* of 7.1 gains "6.1 (last Check)". Layer 7 Dependencies: "Layers 3, 4, 6". This
  creates no cycle (6.1 needs 3.1, 3.3, 4.1).
- **2b/C01.** First statement of 9.2: the old parenthesis did not say which direction Ulirsch,
  Corollary 4.10, covers. That corollary proves the passage from log smoothness to étale charts. The
  route now gives that direction from the suppliers alone. Take `P = M̄_x̄` and a strict chart
  `P → M`. The residue map `Ω¹_log ⊗ k(x̄) → P^gp ⊗ k(x̄)` makes the `dlog` of lifts of a basis of
  `P^gp` independent. Functions `t_j` complete them to a basis; each is shifted by 0 or 1 to be a
  unit. This gives a strict map g to `A_{P,k} × G_m^r`, onto on log differentials at x̄. So g is
  unramified, and étale because X is normal of the same dimension. The simple case uses the central
  chart of 2.3. The other direction keeps the old sentence. I add CrystallineCohomology CR.5.1
  (Logarithmic differentials) to the *Needs:* of 9.2. Its contract now says "used in 9.2 and 9.3".
  The route does not use Kato's (3.12), which CrystallineCohomology does not state. Unramifiedness
  comes from the presentation of `Ω¹_log` (relative log differentials of a strict morphism are the
  Kähler differentials). Étaleness comes from the local structure of unramified morphisms into a
  normal target.
- **2b/N01.** *Needs:* lines: 0.1 gains ConeComplexesAndSubdivisions §1.3; 3.1 gains 1.1 (now "0.1,
  1.1, 2.1, 2.2, 2.3"); 4.4 gains ConeComplexesAndSubdivisions §2.2; 2.2 gains
  AdicCoefficientsAndComparisonsPartII §0.8 (fourth Check). The Layer 2 Dependencies now read
  "AdicCoefficientsAndComparisonsPartII §§0.8, 4.1". The AdicCoefficientsAndComparisonsPartII
  contract now says §0.8 is used for the Checks of 2.2 and 7.1. Each cited section exists:
  ConeComplexesAndSubdivisions §1.3 "Morphisms and slicing functions" and §2.2 "Common refinements"
  at its open head; AdicCoefficientsAndComparisonsPartII §0.8 "Strict normal crossings supports" on
  main.

Pattern search: "simple normal", "any field", "Definition 1.2", "factors through" and "lifts to"
across the README. The other uses of Abramovich–Karu, Definition 1.2 (9.3, second statement) are in
characteristic 0. The third statement of 9.3 ("over any field k of characteristic 0") concerns
perfect fields. 2.3 (a), 3.1 and 6.1 use snc in the absolute sense of §4.17 for toroidal schemes,
where it is right. The Summary's "a variety over an imperfect field" concerns toroidal schemes and
stays.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.2, second Check (new positive half) | `V(xy) ⊆ A²_k`, any k; `V(x) ⊆ A²_{𝔽₂}` at (0,0), (0,1) and at the 𝔽₄-point `x = 0, y² + y + 1 = 0`; D = ∅ | `dx, dy` independent, chart = identity, preimage of `G_m²` = `A² ∖ V(xy)`; at (0,0) `y(x) = 0`, shift by 1: `y − 1` a unit, chart `(x, y − 1)` to `A¹ × G_m`; at (0,1) shift 0; at the 𝔽₄-point `y(x) = ω ∉ {0, 1}`, shift 0; D = ∅: r = 0, étale map to `G_m^n` | holds over every field, including 𝔽₂ | new text |
| 9.2, second Check (perfect case = §4.17) | k = 𝔽_p, `D = V(t^p − a)` with `a = b^p` | `t^p − a = (t − b)^p`, `D_red = V(t − b)`, `d(t − b) = dt ≠ 0`: snc and smooth over k | agrees with "for k perfect these are the §4.17 divisors" | new text |
| 9.2, second Check (negative control) | k imperfect, `a ∉ k^p`, `D = V(t^p − a)` | `O_x` a DVR with uniformizer `t^p − a`, residue field L of degree p: §4.17 snc, toroidal scheme (2.3 (a)); `d(t^p − a) = p t^{p−1} dt = 0`: fails the differential condition; `Ω¹_log ⊗ k(x) = L·dt ⊕ L·dlog(t^p − a)` with `(t^p − a)·dlog(t^p − a) = 0`: not locally free; a chart point maps to a 0-dimensional orbit, which is k-rational, so the residue field would be separable over k, against `L ⊆` it | qualifies as §4.17 snc, fails the new condition, not a toroidal embedding over k | new text |
| 9.2, first Check (unchanged), against the new second Check | `(Spec L, ∅)` | not smooth over k, so outside the second Check (X must be smooth over k) | no conflict | none |
| 9.2, first statement, route from log smoothness (C01) | `(A¹_k, V(t))`, any k; `(A¹_k, ∅)` at a closed point with residue field inseparable over k; rank count | origin: `P = ℕ`, residue map sends `dlog t ↦ 1`, r = 0, g = identity onto `A_{ℕ,k}`; inseparable point x: `P = 0`, `Ω¹ ⊗ k(x) = k(x)·dt`, r = 1, `t − c` a unit for c ∈ {0, 1}, g: `t − c` to `G_m`, étale (`dt ≠ 0`); `dim A_{P,k} × G_m^r = rank P^gp + r = rank Ω¹_log` | route works at inseparable residue fields, where the route of the second statement (perfect k) does not apply | new text |
| 9.2, third statement over perfect k (F02) | k = ℝ, `D = V(x² + y² − 1) ⊆ A²_ℝ`, at the closed point `x = 2, y² = −3` (residue field ℂ); k = ℚ, `D = V(x² − 2y²)` | circle normal, `D_ℂ` a smooth conic, log regular, residue field separable: étale chart by the first two statements; `V(x² − 2y²)` is irreducible over ℚ with a node, not normal, so not strict, and outside the statement | consistent | new text |
| 9.2, third statement over imperfect k (F02 control) | `A¹_k ∖ V(t^p − a) ⊆ A¹_k` | base change: `t^p − a = (t − a^{1/p})^p`, U becomes `A¹_k̄ ∖ {a^{1/p}}`, local model `A¹` at 0: toroidal; boundary Spec L normal: strict; no étale chart (row 3) | "over any field" false, "over a perfect field" kept | new text |
| 1.2 lifting criterion (N01) | log point, `(a,b) ↦ a + 2b`; `(a,b) ↦ a + b` | log lifts: ray (1,2) in `⟨(1,1),(0,1)⟩` only (`x/y ↦ −1 ∉ ℕ`); scheme lifts of the origin: the exceptional line `y = 0` in `ℤ[y, x/y]` and `x = 0` in `ℤ[x, y/x]`, rational points in both; ray (1,1): both charts | "exactly when" and "unique" hold for log morphisms only | qualifier added |
| 7.1 second Check, 9.3 first Check (C01) | `s ↦ s^p` | cokernel `ℤ/p`; `dlog s ↦ p·dlog s = 0` | mathematics unchanged, attribution narrowed | wording |
| *Needs:* additions (N01, N02) | cycles | 6.1 → 3.1, 3.3, 4.1 (before 7.1); 1.1 → 0.1 (before 3.1); 9.1 → 2.2, 3.1, 3.3, no 9.2; CR.5.1, SchemeAndStackFoundations §4.17, AdicCoefficientsAndComparisonsPartII §0.8 on main; ConeComplexesAndSubdivisions §§1.3, 2.2 at its open head, earlier in the order | no cycle, no new supplier roadmap | lines extended |

## Checks run

- **Elaboration**: `lake env lean packages/ToroidalEmbeddings/Suggested.lean`, run from the content
  checkout. Output is two warnings, `declaration uses sorry`, at lines 93 and 109
  (`isIntegral_reesAlgebra_monomialIdeal_iff`, `exists_pow_monomialIdeal_saturatedMultiple`), and no
  error. The two `TauCeti.*` modules imported have object files at the pin; nothing was built.
- **Signatures**: I put `#check @name` for all four declarations into one scratch copy and
  elaborated it. The types are the ones supplied to this round. `hi`, `hσ : IsToricCone i σ`, `G`, `f`
  and the quantifiers `∃ n₀, ∀ n ≥ n₀, ∀ k` are present and agree with README 1.3. `Suggested.lean` is
  unchanged.
- **Dependency check** (command of the brief):
  `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The
  committed README of this branch gives the same line. The reviewers' "47 roadmaps, 181 edges" came
  from an older index.
- **Full gate on a scratch copy** of the three package files:
  `gate ToroidalEmbeddings: … readme-ids-missing=0 … latex=0 tex=0 … depcheck=0 … git=1 … FAIL`. The
  only failure is `git`, because the scratch directory is not a repository.

## For the maintainer

- No Lean name changed. No section or layer was renumbered or renamed. No gap was added or changed.
  No source was added: `sources.toml` is unchanged.
- No new supplier roadmap: SchemeAndStackFoundations §4.17 and CrystallineCohomology CR.5.1 were
  already in the contracts.
- Ownership: no construction was added. The new text is a Check and two proof routes inside 9.2.
- Source caveat now recorded in 9.2: Denef, *Some remarks on toroidal morphisms*, §1 (last paragraph)
  with Proposition 2.1, claims its §2 over any field. It holds over perfect fields only. The planned
  consumer of 9.2 named under Downstream consumers, WeakFactorizationOfBirationalMaps, works in
  characteristic 0 and is not affected.
