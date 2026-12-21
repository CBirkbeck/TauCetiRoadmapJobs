# FIX-RT-PressureLawsAndTaggedPackets~2

Red-team round 2, passes RT-PressureLawsAndTaggedPackets~2a and ~2b. Both have the verdict
"accepted" and raise **no finding** (no R or F ids; the F01 each mentions is round 1's, already
repaired). They make three small corrections (2a/C01, 2b/C01, 2b/C02) and two format notes (2a/N01,
2b/N01). 2a/C01 and 2b/N01 make the same claim and are settled once below. I verified all of them,
applied all of them and dispute none. The `For the human reviewers` sections of both passes were read
and nothing was changed because of them.

## RT-PressureLawsAndTaggedPackets~2a/C01, RT-PressureLawsAndTaggedPackets~2b/N01 (small correction) — applied

1.10, bullet: "`abs(σ(y)) ≤ e^w/√2`" → "`abs(σ(y)) ≤ e^w/2` … (at a complex `σ` the conditions at `σ`
and `σ̄` bound `Re σ(y) + Im σ(y)` and `Re σ(y) − Im σ(y)`, and the sum of their squares is
`2 abs(σ(y))²`)".

Verified: `Arch K` is the set of all embeddings (Conventions), so a complex `σ` comes with `σ̄`. Also
`har_σ = Re σ + Im σ` and `har_σ̄ = Re σ − Im σ`, and `(a + b)² + (a − b)² = 2(a² + b²)`. So `Cube(w)`
gives `abs(σ(y)) ≤ e^w/2`, with equality at `y = i ∈ ℚ(i)` and `e^w = 2` (the Check of 1.10).

## RT-PressureLawsAndTaggedPackets~2a/N01 (format note) — applied

2.6: "of `σ ∈ Gal(K/ℚ)`" → "of a `ℚ`-automorphism `σ` of `K`".

Verified: OAI26lib, DeskTheory/Harvest.lean: `structure Entry` has `color : K ≃ₐ[ℚ] K` (worker's
extraction of that file, lines 21–22), and `Harvest` is a class for a setup over any number field `K`.

## RT-PressureLawsAndTaggedPackets~2b/C01 (small correction) — applied

`sources.toml`, OAI26lib: `cited_for` gains "2.13", and the `version_note`'s list of Analytic/DES
modules gains Codec.

Verified: `caps` is in Analytic/DES/Caps.lean (extraction line 89) and `safe_exists` in
Analytic/DES/Codec.lean (extraction line 70), both at commit 25d68c0, the commit the manifest records.

## RT-PressureLawsAndTaggedPackets~2b/C02 (small correction) — applied

Scope and ownership, last bullet of "It leaves": "(world rules, pressure laws, …)" → "(world rules
and the tag rule, pressure laws, …)", plus one sentence: WAPI.lean states the rules as classes joined
in WAPI, gives no instance of WAPI and gets `Rules` and `TagRules` only from it, and the library's
`destruction` assumes WAPI. It claims only what I read.

Verified: OAI26lib, WAPI.lean: the header calls its contents temporary hypotheses still to be proved
(extraction line 13). `Rules` (line 72) and `TagRules` (line 127) are classes whose docstrings call
them placeholders, and the class `WAPI` (line 136) joins them. Line 140 makes `WAPI.rules` and
`WAPI.tagRules` instances, so `Rules` and `TagRules` come only from `WAPI`, and the file gives no
instance of `WAPI`. In Analytic/DES/Response.lean, `variable [Spectrum.WAPI]` (line 246) stands
directly before `theorem destruction` (line 249).

## Pattern search (all remarks)

- **√2 bound.** 1.10 is the only place with it. 2.9 (`Cube(w)` in SeedGate) restates the
  definition. The route of 2.13 uses the Hartley box of side `e^w` directly, not the √2 bound, so
  its count `((e^w + T)/q)^(n_K)/abs(d_K)^(1/2)` is unchanged.
- **`Gal(K/ℚ)`.** The only other occurrence is step (4) of the route of 5.2. 5.2's theorem
  assumes `K` Galois over `ℚ`, so the Galois group is right there and was kept.
- **Library modules missing from the manifest.** I compared every `.lean` path the README cites
  with the manifest's list. Codec was the only one missing; WAPI.lean and
  Analytic/DES/Response.lean, which the new sentence cites, are already listed.
- **`Suggested.lean`.** It has no declaration or docstring that mentions `Cube`, Harvest, entries
  or the world rules beyond the docstring's description of destruction (§5.8), which stays true.
  So it is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.10 bullet, `Cube(w)` ⇒ `abs(σ(y)) ≤ e^w/2` | real `σ`; `y = i` in `ℚ(i)`, `e^w = 2`; `y = 1 + i`, `e^w = 4`; `y = 2` in `ℚ`, `e^w = 4` | real `σ`: `har_σ(y) = σ(y)`, bound immediate. `i`: `har = ±1 ≤ 1`, `abs(σ(i)) = 1 = 2/2` (sharp; the old bound gave `1.414`). `1 + i`: `har = 2, 0`, squares `4 + 0 = 4 = 2·abs(1 + i)² = 2·2`, `abs = 1.414 ≤ 2`. `2`: `har = 2 ≤ 2`, `abs = 2 ≤ 2` | true and sharp in both the real and the complex case | applied |
| 1.10 bullet, wrong variant `abs(σ(y)) ≤ e^w/(2√2)` | `y = i`, `e^w = 2` | `1` against `0.707` | excluded by the Check of 1.10 | none |
| 2.6 entry with a `ℚ`-automorphism | `K = ℚ(∛2)` (not Galois); `K = ℚ(i)`; `K = ℚ` | `Aut(ℚ(∛2)/ℚ) = {id}`, because the other cube roots of 2 are not real, so only `σ = id` occurs, and `ι_v ∘ σ : K → ℂ_p` is well typed. `ℚ(i)`: two automorphisms, equal to `Gal`. `ℚ`: `{id}` | well defined for every `K`, and agrees with `Gal(K/ℚ)` when `K` is Galois. "`Gal(K/ℚ)`" is undefined for `ℚ(∛2)`, and the Galois group of the closure would not act on `K` | applied |
| 2.6 "separated" with automorphisms | two entries `(id, b, m)`, `(id, b′, m′)` over `ℚ(∛2)` | separated exactly when `b`, `b′` are disjoint, as in the library's `Separate` | unchanged meaning | none |
| scope sentence on WAPI | WAPI.lean declarations; Response.lean, lines 246–249 | 3 classes (`Rules`, `TagRules`, `WAPI`); 1 attribute making the fields of `WAPI` instances; 0 instances of `WAPI`; `destruction` comes after `variable [Spectrum.WAPI]`, and its proof calls `fade` | each clause is a fact of the files read | applied |
| `cited_for` of OAI26lib | sections that cite "OAI26lib:" | 1.1–1.11, 2.1–2.13, 3.1–3.8, 4.1–4.4, 5.1–5.8 against the list | list complete after the change | applied |

## Checks

**Elaboration of `Suggested.lean`.** The file was not changed this round. Running
`lake env lean packages/PressureLawsAndTaggedPackets/Suggested.lean` from the content checkout
gives no error and 8 warnings, all "declaration uses `sorry`", at lines 166, 172, 181, 213, 221,
230, 312 and 318. These are the 8 theorems.

**Signatures.** I put `#check @name` for all 41 declarations in a scratch copy and elaborated it
once. Each elaborated type is identical to the one in the worker's signature list. No section
binder is lost: `K`, `[Field K]` and `[NumberField K]` appear in every type that uses `K`, and
`kernel_self_eq_target` keeps `[IsTotallyComplex K]`. Nothing changed.

**Direction of supply:**

```text
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Needs of the sections:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## For the maintainer

- **Names.** No Lean name and no section id changed. No other roadmap's citations are affected.
- **Supplier additions and gaps.** None: `additions.json` stays `{"additions": []}`, and the `gaps`
  list of `design/plan.json` is unchanged.
- **Ownership.** No new construction was added, so no new ownership question arises.
- **Sources.** No source was fetched. The library files read this round (Harvest.lean,
  WAPI.lean, Analytic/DES/Response.lean, Caps.lean, Codec.lean) were already in the worker's
  sources cache, at the commit the manifest records. No `needs-references.toml` was written.
- **Untrusted text.** Neither review contains text that reads as an instruction to the repairer
  beyond its remarks.
