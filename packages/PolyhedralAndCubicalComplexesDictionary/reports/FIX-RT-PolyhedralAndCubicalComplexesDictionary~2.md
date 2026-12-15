# FIX-RT-PolyhedralAndCubicalComplexesDictionary~2

Both passes of red-team round 2 accepted the roadmap with no finding. Between them they raise one
small correction (pass a, C01) and three format notes (pass a, N01 and N02; pass b, N01). None of
them overlap. Each gets its own section below. Three are applied in `README.md`. N01 of pass a
offers two options, and this round takes the second, so it needs no edit. `Suggested.lean`,
`sources.toml`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-PolyhedralAndCubicalComplexesDictionary~2a/C01 (small correction) — applied

6.2: "The degree of f is the sum of the d_φ" → "When X has finitely many faces, the degree of f
is the natural number Σ_φ d_φ …; with infinitely many faces it is not defined." The sum can be
infinite because `TauCeti.PolygonalComplex.Face` is an arbitrary type. No other statement sums over
all faces or cells.

## RT-PolyhedralAndCubicalComplexesDictionary~2a/N01 (format note) — applied

No edit; this takes the note's second option. The `LW25` entry stays as the record of the search.
Its `cited_for = []` and its `version_note` already say that the README does not cite it and that
arXiv v1 has no cubical complex. Dropping it would invite a repeat of the check, under a second key.

## RT-PolyhedralAndCubicalComplexesDictionary~2a/N02 (format note) — applied

2.1, after the definition of locally finite: added "both notions depend on the index family, not
only on the space and its cells (one segment indexed by infinitely many copies of itself, all
identified, is neither)". The only other place where this matters is 4.1's low-dimensional
comparison, which already says "Up to the choice of the index family".

## RT-PolyhedralAndCubicalComplexesDictionary~2b/N01 (format note) — applied

9.2, *Fundamental group* bullet: "the square of the edge {s, t}, s < t," → "the square of the edge
{s, t}, s < t for a linear order on V chosen as in 9.1,". The rest of the bullet is only
rewrapped. The only other `s < t` is in 9.1, which already names its order.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.1 finite / locally finite depend on Λ | Λ = ℕ, every C_n = [0,1], all glued by the identity; Λ = {0} | (a) holds (p is injective on each C_n), (b) with h = id; the cell p(C_0) is the image of a face of C_n for every n ∈ ℕ (infinitely many), so the complex is not locally finite, and it is not finite since Λ is infinite. Λ = {0} is finite and locally finite, with the same space [0,1] and the same 3 cells | the clause is true | added |
| 2.1 Check "Δ⁰ ⊂ Δ¹ ⊂ ⋯ is not locally finite" | the vertex Δ⁰ | it is the image of a face of C_n for every n | still true under the index definition | none |
| 9.4 "compact special if moreover X is finite" | a redundantly indexed X | the definition asks for some special X with π₁ ≅ G and finite Λ, and reindexing does not change π₁ | unaffected by the clause | none |
| 6.2 degree | the Check: face of length 2 over a face of length 1; no faces; ⊔_{n∈ℕ} copies of the one-loop complex onto one copy | Σ = 2; empty sum 0 (the graph-morphism case of the fourth API bullet); every d_φ = 1, so the sum diverges and the degree is undefined | the Check (degree 2) agrees; the infinite case is now excluded | restated |
| 6.2 composites | f then g, faces φ ↦ f(φ) ↦ g(f(φ)) | d_φ(g∘f) = d_φ(f)·d_(f(φ))(g), face by face | the API speaks of face degrees only, so it is unaffected | none |
| 9.2 order on V | s < t against t < s | squares read from `(0,0)` give classes t⁻¹s⁻¹ts and s⁻¹t⁻¹st = (t⁻¹s⁻¹ts)⁻¹; both normal closures equal ⟨⟨⁅s, t⁆⟩⟩ | π₁(S_Γ, v) ≃* A_Γ for either choice | clause added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | AlgebraicTopology §1.7 | the addition of this package (`additions/two-cell-attachments.md`); the next free id of Layer 1 on main | yes | kernel of π₁ under attaching 2-cells along any loops is their normal closure; the wedge-of-circles presentation. This round leaves the citation unchanged |

2.1 and 6.2 cite no other roadmap; their *Needs:* lines are unchanged.

## Checks

- **Elaboration**: `lake env lean packages/PolyhedralAndCubicalComplexesDictionary/Suggested.lean`
  (from the content checkout) exits 0 with no output in 0.8 s. The file is unchanged and declares
  nothing, so there is no `#check @name` comparison to make: its docstring names each headline and
  the carrier it lacks.
- **Dependency check** (command of the brief):

```
depcheck: 29 roadmaps, 119 edges, 0 problem(s)
```

  No UPWARD, CYCLE or moved line.
- **Scratch gate** (the package's README, `Suggested.lean` and `metadata.toml` before and after this
  round, committed in a scratch repository, `gate . PolyhedralAndCubicalComplexesDictionary --base HEAD~1`):

```
gate PolyhedralAndCubicalComplexesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
```

- Every edited README line is at most 100 characters.
- Gate failures listed in the brief: none.

## For the maintainer

- No name that another roadmap cites has changed, and no Lean declaration changed.
- This round adds no new construction, so it needed no new ownership search against the open
  pull requests.
- The supplier addition AlgebraicTopology §1.7 is unchanged. Both passes again confirm that 1.7 is
  the next free id of that roadmap's Layer 1.
- Neither review contains any suspicious instruction.
