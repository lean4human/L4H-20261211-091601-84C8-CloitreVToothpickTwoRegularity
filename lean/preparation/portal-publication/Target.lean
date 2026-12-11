import Mathlib

def wishpool_target_prop : Prop :=
  let seed : Bool × ℤ × ℤ := (false, 0, 0)
  let initial : Finset (Bool × ℤ × ℤ) := {seed}
  let neighbors : (Bool × ℤ × ℤ) → Finset (Bool × ℤ × ℤ) := fun v =>
    let x := v.2.1
    let y := v.2.2
    if v.1 = true then
      {(false, x, y), (false, x + 1, y), (false, x, y + 1)}
    else
      {(true, x, y), (true, x - 1, y), (true, x, y - 1)}
  let growth : ℕ → Finset (Bool × ℤ × ℤ) × Finset (Bool × ℤ × ℤ) :=
    Nat.rec (motive := fun _ => Finset (Bool × ℤ × ℤ) × Finset (Bool × ℤ × ℤ))
      (initial, initial) (fun time state =>
        let proposals : (Bool × ℤ × ℤ) → Finset (Bool × ℤ × ℤ) := fun v =>
          if time = 0 then {(true, 0, 0), (true, -1, 0)} else neighbors v
        let reached := state.1.biUnion proposals
        let fresh := reached.filter (fun v => v ∉ state.2)
        let born := fresh.filter (fun v =>
          (state.1.filter (fun u => v ∈ proposals u)).card = 1)
        (born, state.2 ∪ reached))
  let count : ℕ → ℤ := fun n =>
    Finset.sum (Finset.range n) (fun time => ((growth time).1.card : ℤ))
  ∃ m : ℕ, ∃ generators : Fin m → ℕ → ℤ,
    ∀ e r : ℕ, r < 2 ^ e → ∃ coefficients : Fin m → ℤ, ∀ n : ℕ,
      count (2 ^ e * n + r) =
        Finset.sum Finset.univ (fun i => coefficients i * generators i n)
