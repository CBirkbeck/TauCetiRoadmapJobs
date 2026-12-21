# FIX-PKG-RankGapsOnThickCrossesPartII~5

Repair of the package after `REV-PKG-RankGapsOnThickCrossesPartII~4`. That review has one finding
(F01; its witness table calls it R01) and one small correction (C01). Only `README.md` changed.
`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the
three units under `additions/` are unchanged.

## F01 (P2) — applied

The finding is right. Filed §15(d), step 8, defines the premise Ω(test, δ, K, n) on a fixed domain:
for every R ≥ 1, vaults over ℬ_(m,w) with algebra ℬ_(Rm,Rw) and index [R]² × {∗}, and the fixed
sign. OAI26lib `BoundedGerbeExponent/Block.lean` matches this: `sign` (line 34 of the extraction)
gives 1 at position 0 and −1 elsewhere, and `Closed` (lines 37–42) quantifies over
`R` with `[NeZero R]`, `Coding.Vault k (Band … m w) (Band … (R*m) (R*w)) (Digit R × Unit)`, M, Λ,
G and L, and asserts `¬ Works … sign …`. `blockade` (lines 57–70) takes `closed : Closed test δ K
n`. The package had instead assumed exclusion for every sign and every vault on a finite nonempty
set. That premise is stronger, so the theorem it gave was weaker than the filed one.

Changed:
- **15.8 premise.** "no working detector … for any sign, vault on a finite nonempty set, …" →
  "Ω(D, δ, K, n): for every R′ ≥ 1, no working detector at (δ, K, n, sign) …, with the fixed sign,
  for any vault over ℬ_(qA,w)(Mark_d) with algebra ℬ_(R′qA,R′w)(Mark_d) and index [R′]² × {∗},
  finite nonempty M, finite Λ, G and letters".
- **15.8 route.** The vault's algebra and index are now named, and the contradiction is with Ω
  at R′ = R. The proof itself is unchanged.
- **15.8 Checks.** A new Check, "The domain of Ω", gives the q = 2 witness. Locator gains
  `(Closed, blockade)`.
- **15.9.** "let no working detector … exist, as in 15.8" → "let Ω(D, δ, K, n) of 15.8 hold".
- **15.3 route (i).** RankTestsAndBlockApproximation §8.7(b) gives exclusion for any sign and
  vault, "in particular Ω of 15.8 holds". The stronger supplier statement is kept here, as the
  review asks.

Why the restored premise is enough for the proof. The route builds exactly one vault: the vault of
15.6 for a transfer along U. It is a vault over ℬ_(qA,w)(Mark_d), with algebra ℬ_(RqA,Rw)(Mark_d)
and index [R]² × {∗}. The tilt U has scale R > 0, because Part I §1.3 defines a tilt of scale r
with r > 0. The gap rows have sums sign(i)·x with the fixed sign. M is the nonempty finite index of
the E_z, and Λ is finite. So the working detector of the route lies in the domain of Ω at R′ = R.

Same pattern searched: `working detector`, `detector exclusion`, `sign`, `15.8`, `15.9` across the
README and `Suggested.lean`. The Layer 15 introduction ("which the detector exclusion forbids"), the
14.3 Check "Uniformity", the Scope paragraph on Coding.Theorem and the supplier contract for §8.7(b)
all speak of the general exclusion of §8.7(b). Each is true as written and was not touched. The
Conventions already fix sign(0) = 1 and sign(i) = −1. `Suggested.lean` states only the detection
law, and its docstring does not mention 15.8. No other occurrence.

## Small corrections

- **C01 (no edit; not disputed).** The finding is the same as the one in the previous round.
  §§0.32 and 0.33 are the next free ids at the end of SchemeAndStackFoundations Layer 0 on main. An
  open revision of that roadmap adds unrelated sections under the same ids. Whichever merges second
  renumbers its addition and its citations; if this package is second, the worker renumbers at the
  port.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Ω, sign | q = 2 | fixed sign (sign(0), sign(1), sign(2)) = (1, −1, −1); row sums sign(i)·x at x = 1: (1, −1, −1), total −1 | Ω covers only this sign. Sign (0, 0, 0) is outside it | F01 |
| Ω, index sets | R′ = 1, 2, 3 | #([R′]² × {∗}) = 1, 4, 9; 3 is not a square, so a vault on 3 elements is outside Ω | Ω is strictly weaker than the all-vault exclusion | F01 |
| Ω, algebra | R′ = 2, qA = 2, w = 3 | vault algebra ℬ_(4,6)(Mark_d); test algebra ℬ_(2,3)(Mark_d) | matches `Band (R*m) (R*w)` over `Band m w` in `Closed` | F01 |
| 15.8 route lies in Ω | tilt of scale R = 2 | 15.6 vault: algebra ℬ_(2qA,2w), I = [2]² × {∗}, #I = 4 = R²; R′ = R = 2 ≥ 1 | Ω applies | none |
| 15.8 route, R ≥ 1 | Part I §1.3: tilt of scale r with r > 0; identity tilt r = 1 | R = 1: I = [1]² × {∗}, one element, algebra ℬ_(qA,w) = C | Ω at R′ = 1 covers it; R = 0 cannot occur | none |
| 15.8 route, M | E_z of index M, M nonempty finite (hypothesis) | Ω requires a nonempty finite M; the hypothesis gives it | Ω applies | none |
| 15.8, empty Λ | Λ = ∅ | G reads the letters affinely with G(z) = u·1; Ω quantifies over finite Λ, empty included (`[Fintype Λ]`) | covered | none |
| 15.3 ⇒ Ω | §8.7(b) at (test, δ, K₀ = 82 + 52c, n₀) | §8.7(b): no working detector for any sign, vault, M, Λ, G, L at some n ≥ n₀ ⇒ in particular for the fixed sign and the vaults of Ω for every R′ ≥ 1 | implication holds | F01 |
| 15.9 uses Ω at K | 15.10: K = 82 + 52c; 15.3 gives Ω at K₀ = 82 + 52c | K = K₀ | the parameters agree | none |
| 15.9 → 15.8 | 15.9 calls 15.8 with G(z) = Θ_(Rw)(T_z), same D, δ, K, n | Ω(D, δ, K, n) passed unchanged | consistent | none |
| "Why 2^n" Check | n = 1 | weights 0 < \|d\| < 2: d = ±1; badness at x = ±1 needed | unchanged by the repair | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 15.8 | RankTestsAndBlockApproximation §8.2 | pull request 7661 at 1531293, `### 8.2 Vaults, words and working detectors` | yes | defines vaults over C with algebra R and index I, and working detectors at (δ, K₀, n, sign) for any sign : Pos → ℤ. Ω restricts R, I and sign |
| 15.8 | RankTestsAndBlockApproximation §1.7 | same head | yes | lightness, unchanged use |
| 15.3 (route) | RankTestsAndBlockApproximation §8.7(b) | same head, `### 8.7 The detector exclusion` | yes | "for any sign, vault, M, Λ, G and L as in (a)": contains Ω for every R′ |
| 15.9 | RankTestsAndBlockApproximation §1.7 | same head | yes | unchanged; Ω reaches 15.9 through 15.8 |

## Checks

- **Elaboration:** `lake env lean packages/RankGapsOnThickCrossesPartII/Suggested.lean`, run from
  the content checkout. Exit 0, with one warning: `declaration uses sorry` at line 337
  (`detection_law`). The file did not change.
- **Signatures:** `Suggested.lean` did not change, and 15.3, 15.8 and 15.9 have no Lean counterpart
  (the docstring names bounded exponent as not statable at the pins). So the 27 elaborated types in
  the worker's `signatures.md` stand. I did not re-run `#check @name`.
- **Dependency check** (`gate --depcheck`):

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Gate failures listed in the brief:** none.

## For the maintainer

- No Lean name, section id or supplier citation changed. Ω is a new name inside 15.8 for the
  premise; 15.9 uses it. No other roadmap cites 15.8 or 15.9.
- No *Needs:* line changed. 15.8 still needs RankTestsAndBlockApproximation §§1.7 and 8.2; §8.7(b)
  is still needed only by 15.3.
- The supplier units (SchemeAndStackFoundations §§0.32, 0.33 and 2.26) are unchanged. The id
  collision is handled as C01 says.
- The review text contains no instructions; it was read as data.

## Beyond the filed text

Nothing new. The Check "The domain of Ω" in 15.8 is the q = 2 witness for the restored premise. No
target, Lean declaration, source or supplier is added.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §15(d), step 8 (contradiction; Ω) | 15.8 | reworded, premise restored as filed: Ω for every R ≥ 1, with algebra ℬ_(Rm,Rw), index [R]² × {∗} and the fixed sign. The filed clause "by RT §11(b) … every test, δ > 0, K, n₀ admit n ≥ n₀ with Ω" is carried in 15.3's route, through RankTestsAndBlockApproximation §8.7(b) |
| §15(d), step 9 (pressing) | 15.9 | reworded; the premise is again "Ω" as filed |
| §15(d), step 10 (choice of n) and §15(c) (bounded exponent) | 15.3 route (i), 15.10 | reworded; the route says that §8.7(b) gives Ω at K = 82 + 52c, as filed step 10 does |
