import NOTT.DistanceCost

/- The common grid is in thousandths. The new boundaries are
   rounded down from the python suggestions. Each interval and all
   endpoint values are proved afresh. -/
namespace Insertion.Dist
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 30000
set_option Elab.async false

def d0 : Goal := ⟨23000,0,26490,true⟩
def list0 : List Item := [⟨1000,12983,0,20⟩, ⟨12983,16688,8,14⟩, ⟨16688,17658,10,13⟩, ⟨17658,18101,11,12⟩, ⟨18101,18462,12,11⟩, ⟨18462,19265,12,12⟩, ⟨19265,21984,15,9⟩, ⟨21984,23000,24,0⟩]
theorem ok0 : check d0 list0=true := by decide +kernel

def d1 : Goal := ⟨6000,2,9956,false⟩
def list1 : List Item := [⟨1000,2000,1,2⟩, ⟨2000,3302,2,2⟩, ⟨3302,4806,3,2⟩, ⟨4806,6000,4,2⟩]
theorem ok1 : check d1 list1=true := by decide +kernel

def d2 : Goal := ⟨10000,3,14006,false⟩
def list2 : List Item := [⟨1000,1772,0,3⟩, ⟨1772,2634,1,3⟩, ⟨2634,3591,2,3⟩, ⟨3591,4840,3,3⟩, ⟨4840,6321,4,3⟩, ⟨6321,9466,6,3⟩, ⟨9466,10000,7,3⟩]
theorem ok2 : check d2 list2=true := by decide +kernel

def d3 : Goal := ⟨14000,4,17921,false⟩
def list3 : List Item := [⟨1000,2593,0,4⟩, ⟨2593,3425,1,4⟩, ⟨3425,4260,2,4⟩, ⟨4260,5198,3,4⟩, ⟨5198,6422,4,4⟩, ⟨6422,7892,5,4⟩, ⟨7892,11032,7,4⟩, ⟨11032,14000,9,4⟩]
theorem ok3 : check d3 list3=true := by decide +kernel

def d4 : Goal := ⟨18000,5,21780,false⟩
def list4 : List Item := [⟨1000,3429,0,5⟩, ⟨3429,5061,2,5⟩, ⟨5061,5884,3,5⟩, ⟨5884,6810,4,5⟩, ⟨6810,8019,5,5⟩, ⟨8019,9482,6,5⟩, ⟨9482,12619,8,5⟩, ⟨12619,18000,12,5⟩]
theorem ok4 : check d4 list4=true := by decide +kernel

def d5 : Goal := ⟨22000,6,25570,false⟩
def list5 : List Item := [⟨1000,4274,0,6⟩, ⟨4274,5897,2,6⟩, ⟨5897,7507,4,6⟩, ⟨7507,8425,5,6⟩, ⟨8425,9624,6,6⟩, ⟨9624,11082,7,6⟩, ⟨11082,14216,9,6⟩, ⟨14216,20630,13,6⟩, ⟨20630,22000,14,6⟩]
theorem ok5 : check d5 list5=true := by decide +kernel

def d6 : Goal := ⟨25000,7,29360,false⟩
def list6 : List Item := [⟨1000,5122,0,7⟩, ⟨5122,7530,3,7⟩, ⟨7530,9128,5,7⟩, ⟨9128,10041,6,7⟩, ⟨10041,11232,7,7⟩, ⟨11232,12685,8,7⟩, ⟨12685,15819,10,7⟩, ⟨15819,22232,14,7⟩, ⟨22232,25000,16,7⟩]
theorem ok6 : check d6 list6=true := by decide +kernel

def d7 : Goal := ⟨29000,8,33200,false⟩
def list7 : List Item := [⟨1000,5972,0,8⟩, ⟨5972,9161,4,8⟩, ⟨9161,10750,6,8⟩, ⟨10750,11659,7,8⟩, ⟨11659,12844,8,8⟩, ⟨12844,14294,9,8⟩, ⟨14294,17426,11,8⟩, ⟨17426,23839,15,8⟩, ⟨23839,29000,19,8⟩]
theorem ok7 : check d7 list7=true := by decide +kernel

structure Bounds (a : Law) (M : Int) : Prop where
  tiny : 30*M ≤ a.S → 26490*a.S ≤ 10000*a.D
  m2 : 9956*a.S ≤ 10000*a.D+10000*M
  m3 : 14006*a.S ≤ 10000*a.D+30000*M
  m4 : 17921*a.S ≤ 10000*a.D+60000*M
  m5 : 21780*a.S ≤ 10000*a.D+100000*M
  m6 : 25570*a.S ≤ 10000*a.D+150000*M
  m7 : 29360*a.S ≤ 10000*a.D+210000*M
  m8 : 33200*a.S ≤ 10000*a.D+280000*M

theorem all_dist {a : Law} {M : Int} (s : a.Setup) (l : a.Local)
    (m : a.Caps M) : Bounds a M :=
  ⟨resolve s l m ok0,
   resolve s l m ok1,
   resolve s l m ok2,
   resolve s l m ok3,
   resolve s l m ok4,
   resolve s l m ok5,
   resolve s l m ok6,
   resolve s l m ok7⟩

#print axioms Insertion.Dist.all_dist
end Insertion.Dist
