# Review of KLRAlgebras (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `ff00df2`, and no blocking finding remains. The title and description now describe this folder's changes, repairing the previous description correction. One small correction concerning untouched text and one format note remain, neither blocking; no additional question requires a human decision.

## C01 — Untouched text: README §6.2 and Scope and ownership understate KacMoodyPartII's freeness result

The supplier boundary remains out of date. In `TauCetiRoadmap/KLRAlgebras/README.md`, lines 947–948 and 1085 describe KacMoodyPartII's freeness result as finite-type, while `TauCetiRoadmap/KacMoodyPartII/README.md` §5.5, lines 789–796, states integral bases of `f_A` and `V_A(λ)` for every symmetrizable datum with finite index set. The finite-type citation is true, but does not describe the supplier's full scope.

These passages are unchanged from the merge base and belong in a separate pull request. There, cite KacMoodyPartII §5.5 for finite `I`, and describe this roadmap's contribution as the arbitrary-index extension and the independent proof through Grothendieck groups.

## N01 — The comparison with §4.1 is absent from §3.2's Needs paragraph

In `TauCetiRoadmap/KLRAlgebras/README.md`, line 517 identifies the Mackey shift with §4.1's twist, while line 528 lists only §3.1, Layer 2 and §§0.3, 1.1. Would append “§4.1 (the twist, for this comparison only)”; the shift formula itself already stands explicitly.

## Previous findings

The review at `ff00df2` had no P1 or P2 finding. Its remarks are accounted for as follows:

- C01 — not repaired: §6.2 still says “KacMoodyPartII §6.3 proves this in finite type”, and Scope and ownership retains the same boundary; carried above for a separate pull request.
- C02 — repaired: the description now names “the remark on Matsumoto's theorem in §0.1, and five declaration names in Provenance”, alongside “KLRAlgebras: 3 → 4.”
- N01 — not repaired: §3.2 still compares its shift with §4.1 without naming that comparison in its Needs paragraph; carried above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 reduced-word independence, cited by the revised description | `S₃`, words `121`, `212`, `f = x₁²x₂` | `∂₁∂₂∂₁f = ∂₁(x₁) = 1`; `∂₂∂₁∂₂f = ∂₂(x₁+x₂) = 1` | both yield 1 | none |
| §3.2 shift and §4.1 twist (N01) | `B₂`, all four weights `α₁+α₂`, `μ = α₁` or `α₂` | Mackey exponents: `−2`, `−4`; twist exponents: `−(α₁,α₁) = −2`, `−(α₂,α₂) = −4` | agree | N01 concerns the pointer only |
| §6.2 freeness comparison (C01) | `A₁`, `Λ = 0`, field `k` | `V_𝒜(0) = 𝒜`: rank 1; `R⁰(0) = k`, positive weights zero: `K₀(R⁰) = 𝒜`, rank 1 | agree | C01 concerns supplier scope only |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Change verified: 0 folder lines since `ff00df2`; against the merge base, 39 additions and 17 deletions, four section headings added, seven layer ids and subjects retained, no Lean declaration or supplier added or removed.
- Title and description compared with the complete folder diff: the Layer 3 division, narrowed citations and both wording changes are disclosed; all outside changes lie in the other named folders or the fingerprint record.
- Sources: 0 locators reopened; no seeded-sample target changed. Pins and Lean signatures are unchanged; prior signature and padding checks stand. Mathlib `Mathlib/GroupTheory/Coxeter/Basic.lean`, line 78, still lists Matsumoto's theorem as work to do.
- Supplier citations re-resolved on main: KacMoody Layer 0; QuantumEnvelopingAlgebras §§0.1, 0.3, 1.0, 1.1, 1.3, 1.3a, 4.1; KacMoodyPartII §§0.1, 1.2, 5.2, 6.3, 6.4; GrothendieckEulerForms §§2.2, 2.6, 4.1, 4.5, 6.1. No section changed in this re-review.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; no failed check was set aside. `metadata.toml` correctly retains `core = true` for algebra.
- Independently rerun: `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`; `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration succeeded with exactly 17 warnings, all for `sorry`; the worktree remains unchanged.
- Filed text: none found.

Overlap check: the previous scope comparison of KacMoodyPartII, QuantumEnvelopingAlgebras, CyclotomicHeckeAlgebras, TwoKacMoodyAlgebras, GeometricKLRAlgebras and TensorProductAlgebrasAndKnotHomology stands. The half quantum group belongs to QuantumEnvelopingAlgebras, finite-index integral forms to KacMoodyPartII, and KLR induction and Serre decompositions here. Current overlap results report no dropped cited id or open-revision-only citation; #6810 also changes this folder and merges cleanly. No ownership change occurs in this re-review.

Source independence: changed passages only; 0 roadmap passages changed, so 0 passages compared with sources. Largest locator share remains Kang–Kashiwara, as recorded previously; sources and arrangement were not reopened because no source, target or layer changed.

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); §3.4 is Rouquier's categorical Serre relation (2-KM Lemma 3.13, Prop. 4.2), which Kang–Kashiwara (2012) use for Layer 6. Rests on the README's references and the three sources read.

Scope: mainstream mathematics — Khovanov–Lauda, Represent. Theory 13 (2009) 309–347 and Trans. Amer. Math. Soc. 363 (2011) 2685–2700; Kang–Kashiwara, Invent. Math. 190 (2012) 699–742: journal references read on the arXiv records. Rouquier's two papers show none there (README: Algebra Colloq. 19, 2012, not verified). No cited author or repository owner is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with its merge target, so no merged fingerprint report could be made; the record's kinds were not assessed.
- Unchanged source locators and source arrangement were not reopened in this incremental review; the previous report's unverified Rouquier journal attribution remains unverified.

## Source issues

- none

## For the human reviewers

- none
