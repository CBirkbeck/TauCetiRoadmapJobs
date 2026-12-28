# FIX-DESIGN-CrystalsAndSyntomicWindowsPartIV~2

Repair of the design of `CrystalsAndSyntomicWindowsPartIV` against the review
`REV-DESIGN-CrystalsAndSyntomicWindowsPartIV` (three findings, no small corrections, no format
notes). Files changed: `packages/CrystalsAndSyntomicWindowsPartIV/design/README.md` and
`packages/CrystalsAndSyntomicWindowsPartIV/design/plan.json`. `sources.toml` is unchanged: no source
was added or dropped.

## F01 (P1) — applied

Old → new: plan target `1.1c`, the clause for reductions, "H(ρ) onto with kernel vec(M) for
reductions" → "for a reduction ρ, H(ρ) onto and every element of its kernel of the form vec(v)".
Added README Check in 1.1(c) and plan test `kernel_inclusion`: (S5) is an inclusion; the kernel of
`H(ρ)` is exactly `vec(p·M(T))`.

Verification. The finding is right. Take `p = 0` in a nonzero test ring `T`, `n ≥ 1` and `ρ = id_T`,
a reduction (kernel `0 = pT`). (S1) gives `H(id_T) = id`, with kernel `0`, while `vec` is injective
(S3), so `vec(M(T)) ≅ T^(2n) ≠ 0`; the plan's equality fails (for `T = 𝔽_2`, `n = 1`: kernel of
order 1, `vec(M(T))` of order 4). The source has the inclusion only: OAI26lib,
`CrystallineCohomology/Shell.lean`, field `red_ker` (an `x` killed by `H(ρ)` is `vec(v)` for some
`v`; extraction lines 63–66). The README 1.1(c) and filed §1(c) already state the inclusion (S5); the
plan alone departed.

The added Check: if `H(ρ)(x) = 0` then `x = vec(v)` by (S5), `vec(ρ∘v) = 0` by (S2), so `ρ∘v = 0` by
(S3) at `S` (a test ring, `p = 0` there), that is `v ∈ p·M(T)`; conversely `H(ρ)(vec(pu)) =
vec(ρ∘(pu)) = 0`. So the kernel is `vec(p·M(T))`, which is `0` in the case above.

Pattern: searched `plan.json` and `README.md` for every "kernel" clause. The others are the kernel of a
reduction (`pT`), the Jacobson-radical hypothesis of 1.1(f), the kernel of the second map of the
three-term complex and the vector block as kernel of `Tan E → Tan A`; all are correct as stated. No
other place states (S5) as an equality.

## F02 (P2) — applied

Old → new: Layer 2 Examples, "every shell of this layer is 0" → `H_Λ` is `0` at every ring, every
initial shell of rank `0` (`H_m` among them) at every test ring, and elsewhere the axioms impose
nothing. Layer 3 Examples, "every package is zero" → `Q(s) = 0` at good test rings, unconstrained
elsewhere.

Verification. The finding is right. A shell's data at a ring that is not a test ring is only the group
`H(s)` (the maps `H(φ)`, `vec`, `sp`, `jet` are given on test rings), every axiom (S1)–(S13) is
imposed on test rings, and a response consists of maps `val_j` for test rings `S` only. So the zero
shell on a base of rank `0` with `H(s) = ℤ/2` for every `s` into a ring that is not a test ring (for
instance `ℚ`, where `1 − p·(1/p) = 0` is not a unit) is still a shell, and still initial. On test rings
1.5(a), against the zero shell (initial by the Check of 1.1(e)), gives `H(s) = 0` for every initial
shell. The shells built in Layer 2 are `0` at more rings than that only when the construction says
so: `H_Λ(s) = (E(s) × M(T))/Rel(s)` is formed at every ring (OAI26lib, `LiftQuot.lean`, `Group`), and
for `n = 0` both factors are `0`; but `H_m` of a model of a rank-zero `A` uses the lifting of `B`,
and at a ring that is not a test ring 2.3(b) takes all of `H(s∘γ)` (OAI26lib,
`SummandPoints.lean`, `fixed`, quantifies over test-ring witnesses). `B` need not have rank `0`:
`A = Spec k` is a retract of any `B` with `j = 0`, `r = 0`. So the sentence now claims vanishing at
every ring for `H_Λ` only, and at test rings for initial shells.

For packages (3.4(e)), `Q(s)` is given at every ring and every law quantifies over good test rings
(and over `T[ε]`, `T″` that are good when `T` is). At a good test ring `T` the reduction
`T → T/pT` has `r : k → T/pT` with `ρ∘s = r∘π` (`ker π = pR`), and (L1), (D3), (D4) give
`0 → 0 → Q(s) → A(r) = 0`, so `Q(s) = 0`. At `s` into a field of characteristic `p` (a test ring, not
good: `p = 0` is a zero divisor) `Q(s) = ℤ/2` with all maps `0` violates no law: the reviewer's
counterexample stands.

Pattern: the same restriction was implicit in the Check of 3.4(e) ("every `Q(s)` with (L1) and (D3),
(D4) is `A(r)`"); it now says "at a good test ring, where (L1), (D3) and (D4) apply", and that at other
rings `Q(s)` is unconstrained. The other rank-zero statements are true as written and unchanged: the
Checks of 1.1(a), (c), (e) (the zero shell, `0` at every ring), the Layer 1 Example (the zero shell
and its `Q`), the Checks of 2.2(b), (d) (`H_Λ = 0` at every ring, as above), the Check of 2.3(c)
(`B = Spec R` has rank `0`, so its `H_Λ`, and the retract `H_m`, vanish at every ring), and the plan
tests `rank_zero`, `rank_zero_package` (already "Q(s) = 0 for good T").

## F03 (P2) — applied

Old → new: Conventions, "Acceptance test": the promise to state in `Suggested.lean` the display laws
for matrices `Φ`, `P`, `V` assumed to satisfy `ΦP = D`, `P` invertible, `V = PE` is removed. The
Lean file states 1.1(f) only; the module docstring names the four headlines as not statable, with
their missing carriers, display over a frame included.

Verification. The finding is right. The proposed statement's hypotheses are matrix identities with no
base, shell or model: over `ℤ_3`, `P = 1`, `Φ = D = diag(3, 1)`, `V = E = diag(1, 3)` give
`ΦP = D`, `V = PE`, `ΦV = VΦ = 3·1`, and the conclusion (the display laws) is algebra on those
hypotheses (the T1 computation of 3.4(d): `F(Dx) = PED(σ∘x) = p·F₁(Dx)`, `F₁(pa·x) = σ(a)F(x)`). The
brief excludes such a stand-in: a headline is stated on its carriers or named as not statable, with
nothing in its place. The headline itself (3.4(d): from an initial shell and its Frobenius, the unique
`P` with `ΦP = D`) needs carriers that the pins lack: groups by points over a base, universal vector
extensions with coordinates, homomorphisms of fibres, shells. A display over a frame is missing too:
pinned Tau Ceti has `TauCeti.DisplayFrame` (RingTheory/DisplayFrame/Basic.lean:82),
`TauCeti.NormalPair` (RingTheory/DisplayFrame/NormalPair.lean:420) and `Tilde.lean`, but no structure
of a display (searched `structure …Display…` and `…Window` in the pinned tree). 1.1(f) stays: it is a
theorem on Mathlib's `Matrix` and the Jacobson radical, as the reviewer notes.

Pattern: no other sentence of the README or the plan promises a Lean statement (searched "Lean file",
"Suggested", "signature", "statable"); the plan has no Lean field.

## Checks

Dependency check (as prescribed):

```text
candidate: CrystalsAndSyntomicWindowsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1067 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (as prescribed):

```text
sections: 0 finding(s) against fe69d2831ce4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`Suggested.lean`: none at the design stage, so no `#check @` run was made and no Lean name was added
or removed. The plan still parses as JSON, and its only changes are the two in F01.

Supplier citations of the changed sections. The changed units are 1.1 (a Check), 3.4 (a Check), the
Examples of Layers 2 and 3, and Conventions; their Needs lines are unchanged. 3.4 cites a roadmap on
main, checked there:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3 | yes, `### 0.3 Display frame` on main | yes | frames `(S, I, φ, φ₁)` with `I + pS` in the Jacobson radical, the frame constant, `p`-frames, strict maps |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.6 | yes, `### 0.6 Normal-decomposable frame pair` on main | yes | `M = L ⊕ T`, `M₁ = L ⊕ IT`, finite free summands |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | yes, `### 0.11 Contravariant Dieudonné display` on main | in part, as 3.4(d) says | the laws `Φ₁(ax) = φ₁(a)Φ(x)`, `Φ` on `M₁` equal to `θΦ₁`, `Φ₁` generating, stated over Zink's frame `D_R`; 3.4(d) takes the same laws over every frame from Lau14, Section 2.1 and Lemma 2.3, as its text says |

The design-stage suppliers (CrystalsAndSyntomicWindows, its Parts II and III,
AbelianDualityAndLiftingPartII) are cited by section ids in the Dependencies paragraphs; no citation
of them changed.

Ownership: the repair adds no construction, carrier or comparison, so no new ownership question
arises.

## Adversarial pass on the changed statements

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| plan 1.1c, (S4)/(S5) as an inclusion | `p = 2`, `T = 𝔽_2`, `n = 1`, `ρ = id`; `p = 3`, `T = ℤ_3 → 𝔽_3`, `n = 1` | first: kernel of order 1, `vec(M)` of order 4, `vec(pM) = {0}`; second: `vec(3, 0) ↦ vec(0, 0) = 0`, `vec(1, 0) ↦ vec(1, 0) ≠ 0` by (S3) | inclusion holds in both; the old equality fails in the first | plan restored to the inclusion |
| 1.1(c) Check: kernel = `vec(p·M(T))` | `T = 𝔽_p`, `n = 1`; `T = ℤ_p`; `T = 0` | `pM = 0`, kernel `0`; kernel `vec(pℤ_p²)`, index `p²` in `vec(M)`; zero ring: both sides `0` (hence "nonzero `T`" in the Check) | holds both ways ((S5)+(S2)+(S3), and (S2)) | Check added |
| Layer 2 Example, `H_Λ` for `n = 0` | `s` into `ℤ_p`, `𝔽_p`, `ℚ` | `E(s) = 0`, `M(T) = 0`, quotient `0` at each | `0` at every ring | stated for `H_Λ` |
| Layer 2 Example, initial shells for `n = 0` | zero shell; zero shell with `ℤ/2` at non-test rings (`ℚ`: `1 − p·(1/p) = 0`, not weakly complete) | test rings: `u_s : H(s) → 0` bijective (1.5(a)), so `H(s) = 0`; at `ℚ`: `ℤ/2`, order 2, yet (S1)–(S13) and (R1)–(R4) only see test rings | `0` at test rings only | restricted |
| Layer 2 Example, `H_m` for `n = 0` | `A = Spec k`, `B = Spec R`, `j = r = id`; `A = Spec k`, `B` of rank 1, `j = r = 0` | first: `H_Λ = 0` at every ring, retract `0`; second: `r∘j = 0 = id` on the trivial group, a model, and at non-test rings `H_m(s) = H_Λ(s∘γ)` (2.3(b)) for `B` | first `0` everywhere (2.3(c) Check unchanged); second only at test rings asserted | covered by "initial shell of rank 0" |
| 3.4(e) Check, `n = 0` | `T = ℤ_p` with `ρ : ℤ_p → 𝔽_p`, `r` from `ker π = pR`; `T = 𝔽_p` | `0 → M(T) = 0 → Q(s) → A(r) = 0 → 0` gives `Q(s) = 0`, complex `0 → 0 → 0`; at `𝔽_p` no law, `Q(s) = ℤ/2` allowed (order 2) | holds at good test rings only | Check made explicit |
| Layer 3 Example, packages for `n = 0` | package with `Q = 0` at good rings, `ℤ/2` elsewhere, all maps `0`, empty matrices | local, reduction, naturality, modulo-`p` laws and (N) quantify over good `T` (and `T[ε]`, `T″`, good when `T` is: `T[ε] ≅ T²` as a `T`-module, so `p` stays regular) and read `0 = 0`; `P` is the `0 × 0` matrix, invertible | laws hold; `Q(s) = ℤ/2 ≠ 0` at `𝔽_p` | restricted to good test rings |
| Conventions, the removed matrix statement | `ℤ_3`, `P = 1`, `Φ = diag(3, 1)`, `V = diag(1, 3)`, `σ = id` | `ΦP = D`, `V = PE`, `ΦV = 3·1`, `F(Dx) = E·D·x = 3x = 3F₁(Dx)` with `F₁(Dx) = x` | hypotheses met with no base or shell: no test of 3.4(d) | removed; docstring plan names the headline not statable |
| Conventions, 1.1(f) kept | `ℤ → 𝔽_3` against `ℤ_3 → 𝔽_3`, `1 × 1` matrix `4` | `4 ≡ 1`; `4` is not a unit of `ℤ` (Jacobson radical `0`), `1/4 ∈ ℤ_3` | the hypothesis separates the two; statable on Mathlib matrices | none |

## Beyond the filed text

- The README Check of 1.1(c) and the plan test `kernel_inclusion` (the exact kernel `vec(p·M(T))` and
  the boundary case `p = 0`, `ρ = id`).
- The rank-zero Examples of Layers 2 and 3 and the Check of 3.4(e), now stated on the domains where
  the axioms apply, with the `ℤ/2` instances.
- The acceptance-test plan (Conventions), which the filed text does not contain.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1(c) Shells, (S1)–(S13) | README 1.1(c) (unchanged statement), plan 1.1c | same: the plan's clause for (S4)/(S5) returns to the filed inclusion after F01; a Check added |
| §4(e) Packages | README 3.4(e) (statement unchanged) | same: only its rank-zero Check was made explicit (F02) |
