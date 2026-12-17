import Std
open Lean.Grind
theorem centered {R : Type} [CommRing R] (a b c d e f g h i s : R)
(r : a+b+c=s) (t : d+e+f=s) (u : g+h+i=s)
(v : a+d+g=s) (w : b+e+h=s) (x : c+f+i=s)
(y : a+e+i=s) (z : c+e+g=s) :
 s = 3*e ∧ b = 3*e-a-c ∧ d=e+c-a ∧ f=e+a-c ∧ g=2*e-c ∧ h=a+c-e ∧ i=2*e-a := by
  have hs : s = 3*e := by grind
  refine ⟨hs, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · clear t u v w x y z
    grind
  · clear r t u w x y
    grind
  · clear r t u v w z
    grind
  · clear r t u v w x y
    grind
  · clear t u v x y z
    grind
  · clear r t u v w x z
    grind

theorem construct {R : Type} [CommRing R] (e a b : R) :
    let A := e+a
    let B := e-a-b
    let C := e+b
    let D := e+b-a
    let F := e+a-b
    let G := e-b
    let H := e+a+b
    let I := e-a
    A+B+C=3*e ∧ D+e+F=3*e ∧ G+H+I=3*e ∧ A+D+G=3*e ∧ B+e+H=3*e ∧
    C+F+I=3*e ∧ A+e+I=3*e ∧ C+e+G=3*e := by
  dsimp
  grind

-- Boolean tables have n entries. Every index below is reduced modulo n.
def squares (n : Nat) : Array Bool := Id.run do
  let mut sq := Array.replicate n false
  for j in [:n] do
    sq := sq.set! (j*j%n) true
  return sq

def offsets (n e : Nat) (sq : Array Bool) : List Nat := Id.run do
  let mut xs := []
  for x in [1:(n+1)/2] do
    if sq[(e+x)%n]! && sq[(e+n-x)%n]! then xs := x :: xs
  return xs

def good (n e a b : Nat) (sq : Array Bool) : Bool :=
  let r := a+b
  let t := a-b
  sq[(e+r)%n]! && sq[(e+n-r)%n]! && sq[(e+t)%n]! && sq[(e+n-t)%n]! &&
  [0,a,n-a,b,n-b,r,n-r,t,n-t].eraseDups.length == 9

#print axioms centered
#print axioms construct

-- Count unordered sign classes at every divisor center. C repeats centers.
def census (n : Nat) : Nat × Nat := Id.run do
  let sq := squares n
  let mut seen := []
  let mut B := 0
  let mut C := 0
  for d in [1:n+1] do
    if n%d != 0 then continue
    let e := d*d%n
    let xs := offsets n e sq
    let mut k := 0
    for a in xs do
      for b in xs do
        if b < a && good n e a b sq then k := k+1
    C := C+k
    if !seen.contains e then
      B := B+k
      seen := e :: seen
  return (B,C)


-- The first index attaining the running maximum is a strict record.
-- Start at 2, so R 0 and R 1 are irrelevant.
def StrictRecord (R : Nat → Nat) (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ m, 2 ≤ m → m < n → R m < R n

theorem peak (R : Nat → Nat) (N : Nat) (hn : 2 ≤ N) :
    ∃ n, n ≤ N ∧ StrictRecord R n ∧ ∀ m, 2 ≤ m → m ≤ N → R m ≤ R n := by
  induction N with
  | zero => omega
  | succ k ih =>
    by_cases h : 2 ≤ k
    · obtain ⟨n,hnk,hr,hmax⟩ := ih h
      by_cases better : R n < R (k+1)
      · refine ⟨k+1, by omega, ⟨hn, ?_⟩, ?_⟩
        · intro m hm lt
          exact Nat.lt_of_le_of_lt (hmax m hm (by omega)) better
        · intro m hm le
          by_cases eq : m = k+1
          · exact Nat.le_of_eq (congrArg R eq)
          · exact Nat.le_trans (hmax m hm (by omega)) (Nat.le_of_lt better)
      · refine ⟨n,by omega,hr,?_⟩
        intro m hm le
        by_cases eq : m = k+1
        · rw [eq]; omega
        · exact hmax m hm (by omega)
    · refine ⟨k+1,by omega,⟨hn,by intros; omega⟩,?_⟩
      intro m hm le
      exact Nat.le_of_eq (congrArg R (by omega))

-- Scale inequalities by 1152. K bounds the squared error coefficient.
theorem dominates (X K E L U : Nat) (big : K + 1152 ≤ X)
    (err : E^2 ≤ K*X^3) (lower : 32*X^2 ≤ 1152*L+1152*X)
    (upper : 1152*U ≤ 27*X^2+E) : U < L ∧ X < L := by
  have e : E ≤ X^2 := by
    apply Nat.le_of_not_gt
    intro h
    have h₁ := Nat.mul_le_mul_right (X^3) (show K ≤ X by omega)
    have h₂ := Nat.pow_le_pow_left (show X^2+1 ≤ E by omega) 2
    have h₃ : (X^2+1)^2 = X*X^3+2*X^2+1 := by grind
    omega
  have hx : 1152*X ≤ X^2 := by
    rw [Nat.pow_two]
    exact Nat.mul_le_mul_right X (by omega)
  omega

-- Conditional on the two estimates in the paper (unbounded lower samples
-- and a uniform upper bound), any fixed initial segment can be escaped.
theorem infinitelyMany (R : Nat → Nat) (allowed : Nat → Prop) (K : Nat)
    (samples : ∀ T : Nat, ∃ X : Nat, T ≤ X ∧ 32*X^2 ≤ 1152*R X+1152*X)
    (bound : ∀ X n : Nat, 2 ≤ n → n ≤ X → allowed n →
      ∃ E : Nat, E^2 ≤ K*X^3 ∧ 1152*R n ≤ 27*X^2+E)
    (N : Nat) : ∃ n, N < n ∧ StrictRecord R n ∧ ¬allowed n := by
  obtain ⟨m,_,_,old⟩ := peak R (N+2) (by omega)
  obtain ⟨X,hx,lo⟩ := samples (K+1152+R m)
  obtain ⟨n,le,hr,top⟩ := peak R X (by omega)
  have hi := top X (by omega) (by omega)
  have large := (dominates X K 0 (R X) 0 (by omega) (by simp) lo (by simp)).2
  refine ⟨n, ?_, hr, ?_⟩
  · apply Nat.lt_of_not_le
    intro h
    have := old n hr.1 (by omega)
    omega
  · intro ha
    obtain ⟨E,he,hu⟩ := bound X n hr.1 le ha
    exact Nat.not_lt_of_le hi (dominates X K E (R X) (R n) (by omega) he lo hu).1

-- Algebra after forbidden-line inclusion-exclusion. The h/4 floors cancel.
theorem evenPairs (j : Int) :
    let h := 6*j+3
    (h-1)*(h-2) - 2*((3*j+1)+(3*j+1)+2*j+j-1) = (h-3)^2 := by
  dsimp; grind

theorem oddPairs (j f : Int) :
    let h := 6*j+3
    4*(3*j+1)*(3*j) - 8*(f + j + (2*j-f)) = (h-3)*(h-5) := by
  dsimp; grind

#print axioms infinitelyMany
#print axioms evenPairs
#print axioms oddPairs

-- Positive sign representatives of the four opposite pairs: a,b,r,t.
-- Fold r=a+b at n/2. Include the even antipode in the exclusions.
theorem forbidden (n a b : Nat) (hb : 0 < b) (ha : b < a) (hn : 2*a < n) :
    let r := min (a+b) (n-(a+b))
    let t := a-b
    (2*r < n ∧ a ≠ r ∧ b ≠ r ∧ a ≠ t ∧ b ≠ t ∧ r ≠ t) ↔
    (2*(a+b) ≠ n ∧ a ≠ 2*b ∧ 2*a+b ≠ n ∧ a+2*b ≠ n) := by
  dsimp
  omega

-- Exclude all unintended intersections (5 ∤ n).
theorem overlaps (n a b : Nat) (ha : b < a) (hn : 2*a < n)
    (h5 : n%5 ≠ 0) :
    ((2*(a+b) = n ∧ a = 2*b) → n = 6*b) ∧
    ((2*a+b = n ∨ a+2*b = n) → 2*(a+b) ≠ n ∧ a ≠ 2*b) ∧
    (2*a+b = n → a+2*b ≠ n) := by omega

-- Each successive 3-power multiplies the previous residue mod 5 by 3.
theorem threePower (k : Nat) : (3^k : Nat)%5 ≠ 0 ∧ (3^k : Nat)%2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

theorem lowerSample (h L : Nat) (hh : h ≥ 3) (hl : (h-3)^2 ≤ L) :
    32*(6*h)^2 ≤ 1152*L + 1152*(6*h) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hh
  have he : 32*(6*(3+d))^2+10368 = 1152*d^2+1152*(6*(3+d)) := by grind
  rw [show 3+d-3=d by omega] at hl
  omega

#print axioms forbidden
#print axioms overlaps
#print axioms threePower
#print axioms lowerSample

-- Express the finite check as inequalities usable by other theorems.
def upperTest (N M : Nat) : Bool :=
  (List.range N).all fun n => n < 2 || (let z := census n; z.1 ≤ z.2 && z.2 ≤ M)

theorem bounds : upperTest 486 3860 = true ∧ census 486 = (6120,6120) ∧
    upperTest 1458 32460 = true ∧ census 1458 = (58176,58176) := by native_decide

theorem fromUpper (R : Nat → Nat) (N M : Nat) (lo : 2 ≤ N)
    (ub : ∀ n, 2 ≤ n → n < N → R n ≤ (census n).2)
    (check : upperTest N M = true) (large : M < R N) : StrictRecord R N := by
  refine ⟨lo, ?_⟩
  intro n h l
  have t := List.all_eq_true.mp check n (List.mem_range.mpr l)
  simp [Nat.not_lt.mpr h] at t
  exact Nat.lt_of_le_of_lt (Nat.le_trans (ub n h l) t.2) large

theorem twoRecords : StrictRecord (fun n => (census n).2) 486 ∧
    StrictRecord (fun n => (census n).2) 1458 := by
  obtain ⟨b,c,d,e⟩ := bounds
  constructor
  · apply fromUpper _ _ 3860 (by decide) (by intros; exact Nat.le_refl _) b
    simp [c]
  · apply fromUpper _ _ 32460 (by decide) (by intros; exact Nat.le_refl _) d
    simp [e]

#print axioms twoRecords

-- Trace the constants all the way from the two center bounds to records.
-- t may be chosen as ceil(sqrt p). Z,Y count the two contributions.
theorem envelope (X p t Z Y U : Nat) (hp : 1 ≤ p) (ht : 1 ≤ t)
    (ht2 : t^2 ≤ 4*p) (px : 2*p ≤ X) (hu : U ≤ Z+Y)
    (hz : 16*Z ≤ p*(p+3+2*t))
    (hy : 32*Y ≤ (p+8)^2 + 4*(1+t)*(p+8)) :
    ∃ E : Nat, E^2 ≤ (5832^2*4)*X^3 ∧ 1152*U ≤ 27*X^2+E := by
  refine ⟨5832*p*t, ?_, ?_⟩
  · have h := Nat.mul_le_mul_left (5832^2*p^2) ht2
    have e1 : (5832*p*t)^2 = 5832^2*p^2*t^2 := by grind
    have e2 : 5832^2*p^2*(4*p) = 5832^2*4*p^3 := by grind
    rw [e1]
    rw [e2] at h
    exact Nat.le_trans h (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3))
  · have hx := Nat.pow_le_pow_left px 2
    have e1 : (2*p)^2 = 4*p^2 := by grind
    have e2 : p*(p+3+2*t) = p^2+3*p+2*(p*t) := by grind
    have e3 : (p+8)^2+4*(1+t)*(p+8) = p^2+20*p+96+4*(p*t)+32*t := by grind
    have hpt := Nat.le_mul_of_pos_right p ht
    have htp := Nat.le_mul_of_pos_left t hp
    rw [e1] at hx
    rw [e2] at hz
    rw [e3] at hy
    rw [Nat.mul_assoc]
    omega

theorem recordsFromCenters (R : Nat → Nat) (allowed : Nat → Prop)
    (family : ∀ k : Nat, (3^(k+1)-3)^2 ≤ R (6*3^(k+1)))
    (centers : ∀ n : Nat, 2 ≤ n → allowed n →
      ∃ p t Z Y : Nat, n = 2*p ∧ 1 ≤ p ∧ 1 ≤ t ∧ t^2 ≤ 4*p ∧ R n ≤ Z+Y ∧
      16*Z ≤ p*(p+3+2*t) ∧ 32*Y ≤ (p+8)^2+4*(1+t)*(p+8))
    (N : Nat) : ∃ n, N < n ∧ StrictRecord R n ∧ ¬allowed n := by
  apply infinitelyMany R allowed (5832^2*4) _ _ N
  · intro T
    have large : T+3 ≤ 3^(T+1) := by
      induction T with
      | zero => decide
      | succ t ih => rw [Nat.pow_succ 3 (t+1)]; omega
    exact ⟨6*3^(T+1),by omega,lowerSample _ _ (by omega) (family T)⟩
  · intro X n hn le ha
    obtain ⟨p,t,Z,Y,rfl,hp,ht,hs,hu,hz,hy⟩ := centers n hn ha
    exact envelope X p t Z Y _ hp ht hs le hu hz hy

#print axioms recordsFromCenters

theorem recordsB : StrictRecord (fun n => (census n).1) 486 ∧
    StrictRecord (fun n => (census n).1) 1458 := by
  obtain ⟨b,c,d,e⟩ := bounds
  constructor
  · apply fromUpper _ _ 3860 (by decide) _ b
    · simp [c]
    · intro n hn ln
      have t := List.all_eq_true.mp b n (List.mem_range.mpr ln)
      simp [Nat.not_lt.mpr hn] at t
      exact t.1
  · apply fromUpper _ _ 32460 (by decide) _ d
    · simp [e]
    · intro n hn ln
      have t := List.all_eq_true.mp d n (List.mem_range.mpr ln)
      simp [Nat.not_lt.mpr hn] at t
      exact t.1

#print axioms recordsB

-- At these specific endpoints, a unit-square taking one normalized
-- configuration to another fixes the center and every admissible step.
def rigid (n : Nat) : Bool := Id.run do
  let sq := squares n
  let es := ((List.range n).filter (fun d => n%(d+1) == 0)).map (fun d => (d+1)^2%n)
  for e in es.eraseDups do
    let xs := offsets n e sq
    if xs.length < 2 then continue
    for u in [:n] do
      if Nat.gcd u n != 1 then continue
      let v := u*u%n
      if es.contains (v*e%n) then
        if v*e%n != e || xs.any (fun x => v*x%n != x) then return false
  return true

theorem endpointRigidity : rigid 486 = true ∧ rigid 1458 = true := by native_decide

#print axioms endpointRigidity
