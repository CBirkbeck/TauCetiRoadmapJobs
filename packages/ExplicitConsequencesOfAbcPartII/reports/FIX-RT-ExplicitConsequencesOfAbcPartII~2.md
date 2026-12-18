# FIX-RT-ExplicitConsequencesOfAbcPartII~2

Both red-team passes of round 2 (a and b) accepted the roadmap and raised no finding (no R or F item). Between them they raised two small corrections and four format notes, and one pair overlaps (a/C01 = b/C01). I checked every item against the cached AAC26 files, the pinned Tau Ceti and the roadmaps on main, and all of them hold. All are applied, two of them also at a second place where the same pattern occurs. Nothing is disputed and `Suggested.lean` is unchanged. Each item has its own section below.

## RT-ExplicitConsequencesOfAbcPartII~2a/C01, RT-ExplicitConsequencesOfAbcPartII~2b/C01 (small correction) — applied

Summary, fourth headline bullet: "for every number field F of degree at most d, nonzero a, b ∈ F and n ≥ …, a solution of a·xⁿ + b·yⁿ = 1 in F has xy = 0, or x and y roots of unity" → "for every number field F with [F : ℚ] ≤ d, all a, b ∈ F with ab ≠ 0 and every n ≥ …: if a·xⁿ + b·yⁿ = 1 with x, y ∈ F, then xy = 0 or x and y are both roots of unity". This is the wording 10.1 and 10.3 already use.

Pattern: no other sentence of the README or `Suggested.lean` uses "a solution of … has". The 10.3 docstring already reads like the new text.

## RT-ExplicitConsequencesOfAbcPartII~2b/C02 (small correction) — applied

Conventions, Sources: "the Lean definitions of a Büchi sequence and of the step function of 5.2 coincide" → "the Lean definitions of a k-full number (1.1), of an integer powerful outside D (1.2), of a Büchi sequence (8.6) and of the step function and the run bound of 5.2 coincide". The `version_note` of `sources.toml` says the same.

Evidence:
- `IsKFull` is the predicate at AAC26 FS/ExplicitAbcConsequences.lean line 38, with the prime named l.
- `IsPowerfulOutside` is P5/CSV/CorollariesCondition2.lean lines 46–47, word for word.

Pattern: the run bound was missing from the list too. `runBound C = (runStep C)^[99⁵]` is the source's `valueRunBound` once its `iterate99Pow (boxSumStep C) 5` is unfolded (FS/BuchiProblem.lean lines 90–96), so I added it. `AbcBound` and `logRadical` carry the parent's bodies, and the Conventions already say so.

The note came to 1057 characters, over the manifest's limit of 1000. I shortened three of its clauses without changing what they say. It is now 990 characters, and the worker's `manifest_text_problems` returns no problem.

## RT-ExplicitConsequencesOfAbcPartII~2a/N01 (format note) — applied

Layer 9 Dependencies: "Layers 5–8; ExplicitConsequencesOfAbc §2.3, §3.1–§3.3" → "Layers 5–8; ExplicitConsequencesOfAbc §2.1, §2.3, §3.1–§3.3". The needs line of 9.2 cites §2.1 for the constant C₅. At the head of the parent's open pull request, §2.1 ("Towers and the named constants") defines C₅(d, n) = T_(100(d+1))(d + n).

## RT-ExplicitConsequencesOfAbcPartII~2a/N02 (format note) — applied

10.3 *Needs:* "…; ExplicitConsequencesOfAbc §2.1, §2.3." → "…; ExplicitConsequencesOfAbc §2.1, §2.3; ClassicalArithmeticCompletion §6.6, §6.49 and §6.60, for the comparison only." The route of 10.3 names §6.49 and §6.60 directly, and §6.6 enters through 4.2.

Pattern: the comparison paragraph of 4.2 cites the same three sections and HeightsAndUnits §1.3, and its needs line named none of them. That line now ends "; ClassicalArithmeticCompletion §6.6, §6.49 and §6.60 and HeightsAndUnits §1.3, for the comparison only."

The Layer 4 and Layer 10 Dependencies are left as they are, since a comparison is not a dependency. The Scope section's "For comparison only" list already names all four.

## RT-ExplicitConsequencesOfAbcPartII~2a/N03 (format note) — applied

Conventions, Polynomials: "(Tau Ceti `Polynomial.discr_ne_zero_iff`)" → "(Tau Ceti `Polynomial.separable_map_iff_map_discr_ne_zero`, along the injective map ℤ → ℚ, which keeps lc(p) nonzero)". The supplier line for `TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean` makes the same swap.

Evidence at the pin:
- `discr_ne_zero_iff` (line 787) takes `{K} [Field K] {f : K[X]} (hf : f ≠ 0)`.
- `separable_map_iff_map_discr_ne_zero` (line 800) takes `(f : R[X]) (φ : R →+* K) (hlc : φ f.leadingCoeff ≠ 0)` and concludes `(f.map φ).Separable ↔ φ f.discr ≠ 0`.

Pattern: no other place in the README names `discr_ne_zero_iff`.

## RT-ExplicitConsequencesOfAbcPartII~2b/N01 (format note) — applied

Route of 8.5: "If t is constant, f is a square in ℚ[X]." → "If t is constant, its value is then a square of ℚ, so f is a square in ℚ[X]." On the root-free block, t(i) = f(i)/e(i)² is a square. For f = 2X², t = 2, and 2i² is not a square for i ≥ 1, so f is no counterexample.

## Checks

- **Elaboration.** I ran `lake env lean` on `packages/ExplicitConsequencesOfAbcPartII/Suggested.lean` from the content checkout. It exits 0 with 13 "declaration uses `sorry`" warnings (one per theorem) and no error. The file is unchanged this round, and it imports no Tau Ceti module.
- **`#check @name`.** I put all 24 declarations in one scratch copy and elaborated it once. The types are those of `signatures.md`, and each matches its README statement; nothing changed, since no Lean line changed. No binder can be lost, because the file has no `variable`.
- **Dependency check** (the brief's command): `depcheck: 41 roadmaps, 134 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- **Full gate on a scratch copy** (README, `Suggested.lean`, `metadata.toml`): every counter is 0 except `git=1`, which only means the scratch copy is not a git repository.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name is found nowhere. The new name `Polynomial.separable_map_iff_map_discr_ne_zero` resolves.
- **Manifest.** `manifest_text_problems` on `sources.toml` returns `[]`.
- **Sources.** No new source was cited and nothing was fetched, so `needs-references.toml` was not written.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary, asymptotic Fermat | ℚ(√−3), a = b = 1, x = (1 + √−3)/2, y = (1 − √−3)/2, n ≡ ±1 (mod 6); x = 0; n = 0 | xⁿ + yⁿ = 2cos(nπ/3) = 1, both roots of unity, allowed; x = 0 gives xy = 0, allowed; C_F(d) ≥ R + 1 ≥ 11, so n = 0 never occurs | same statement as 10.3 and its Lean | wording |
| Conventions, separability criterion | X², 2X, the constant 2, X² − 1, 2X² + 1 | disc 0, not separable; disc 1 (linear), separable; disc 1 (constant), a unit, separable; disc 4, separable; disc −8, separable; φ(lc) = lc ≠ 0 in each case | true in both directions; φ injective, so φ(disc) ≠ 0 exactly when disc ≠ 0 | citation |
| Conventions, Sources: coinciding definitions | `IsKFull`, `IsPowerfulOutside`, `runStep`, `runBound` against AAC26 | `0 < n ∧ ∀ p, p.Prime → p ∣ n → p ^ k ∣ n` equals FS line 38 up to l ↔ p; `IsPowerfulOutside` equals CSV lines 46–47; `runStep` equals `boxSumStep`; `runBound` equals `G^[99 ^ 5]` with G = `boxSumStep C` | true | sentence |
| 8.5 route, constant t | f = 2X²; f = 4X²; f = X²(X + 2) | t = 2: f(1) = 2 is not a square, so no counterexample; t = 4 = 2²: f = (2X)²; t = X + 2 is not constant | true | clause |
| Layer 9 Dependencies | needs lines of 9.1, 9.2 | 9.1: Layers 5–8, parent §3.1; 9.2: parent §2.1, §2.3, §3.2, §3.3 | union = Layers 5–8, §2.1, §2.3, §3.1–§3.3 | added §2.1 |
| 10.3 and 4.2 needs (comparison) | g(d) of the comparison at d = 1, 2 | g(d) = d/log(1 + 1/(4·exp(1)·d²)): 1/0.0880 = 11.4 at d = 1, 2/0.0227 = 88.1 at d = 2, against g_B(1) = 8216 | comparison only, no edge needed | needs lines |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies | ExplicitConsequencesOfAbc §2.1 | yes (head of its open new-roadmap pull request) | yes | C₅(d, n) = T_(100(d+1))(d + n) |
| 10.3 (comparison) | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes (main: "Mahler measure versus house", "Dobrowolski's house bound", "Dobrowolski's lower bound for the Mahler measure") | yes | comparison only |
| 4.2 (comparison) | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes (main) | yes | comparison only |
| 4.2 (comparison) | HeightsAndUnits §1.3 | yes (main, Completed: "Kronecker's theorem and the height gap") | yes | comparison only |

## For the maintainer

- No Lean name, README id, heading or anchor changed. No addition was made (`additions.json` stays empty), and `design/plan.json` is untouched.
- The only library name that changed is in the Conventions and the Tau Ceti supplier contract: `Polynomial.discr_ne_zero_iff` is replaced by `Polynomial.separable_map_iff_map_discr_ne_zero`. Both exist at the pin, in the same file.
- No new target or construction was introduced, so no new ownership search was needed; the reviews' searches stand.
- The `sources.toml` `version_note` is now 990 characters. A later addition to it must shorten something else first.
- The licence questions in both reviews' "For the human reviewers" sections are for the humans. The README and the manifest now name every Lean definition whose body coincides with the source's: k-full, powerful outside D, Büchi sequence, step function and run bound.
