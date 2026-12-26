module

public import NOTT.KProof.Cover.C021

@[expose] public section

namespace NOTTKernel
open Insertion.Tree
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

def keysB01056 : List Node := ((keysB00989 ++ keysB00999) ++ (keysB01029 ++ keysB01055))
theorem coverB01056 : Covers 7 [([0,0,1,7],7)] keysB01056 :=
  splitNode ([0,0,1,7],7) (concatenate (concatenate coverB00989 coverB00999) (concatenate coverB01029 coverB01055)) (by decide +kernel) (by decide +kernel)

def keysB01057 : List Node := (keysB00958 ++ (keysB00980 ++ keysB01056))
theorem coverB01057 : Covers 8 [([0,0,1],7)] keysB01057 :=
  splitNode ([0,0,1],7) (concatenate coverB00958 (concatenate coverB00980 coverB01056)) (by decide +kernel) (by decide +kernel)

def rootsG0766 : List Node := [([0,0,2],3),([0,0,3],3)]
def keysG0766 : List Node := [([0,0,2],3),([0,0,3,1],3),([0,0,3,2],3),([0,0,3,3],3),([0,0,3,7],3)]
theorem coverG0766 : Covers 8 rootsG0766 keysG0766 := by
  unfold Covers
  decide +kernel

def keysB01059 : List Node := (keysB00808 ++ (keysB01057 ++ keysG0766))
theorem coverB01059 : Covers 9 [([0,0],3)] keysB01059 :=
  splitNode ([0,0],3) (concatenate coverB00808 (concatenate coverB01057 coverG0766)) (by decide +kernel) (by decide +kernel)

def rootsG0767 : List Node := [([0,1,0],0)]
def keysG0767 : List Node := [([0,1,0,0],0),([0,1,0,0],3),([0,1,0,1],0),([0,1,0,3,0],0),([0,1,0,3,0],3),([0,1,0,3,1],0),([0,1,0,3,3],0),([0,1,0,3,4],0),([0,1,0,3,5],0),([0,1,0,3,7],0),([0,1,0,3,11],0),([0,1,0,3,15],0),([0,1,0,4],0),([0,1,0,5],0),([0,1,0,7],0)]
theorem coverG0767 : Covers 8 rootsG0767 keysG0767 := by
  unfold Covers
  decide +kernel

def rootsG0768 : List Node := [([0,1,0,1],3)]
def keysG0768 : List Node := [([0,1,0,1,1],3),([0,1,0,1,3],3),([0,1,0,1,4],3),([0,1,0,1,5],3),([0,1,0,1,7],3),([0,1,0,1,9],3),([0,1,0,1,11],3),([0,1,0,1,13],3),([0,1,0,1,15],3)]
theorem coverG0768 : Covers 7 rootsG0768 keysG0768 := by
  unfold Covers
  decide +kernel

def rootsG0769 : List Node := [([0,1,0,3,1],3),([0,1,0,3,3],3)]
def keysG0769 : List Node := [([0,1,0,3,1],3),([0,1,0,3,3,1],3),([0,1,0,3,3,3],3),([0,1,0,3,3,4],3),([0,1,0,3,3,5],3),([0,1,0,3,3,7],3),([0,1,0,3,3,11],3),([0,1,0,3,3,15,1],3),([0,1,0,3,3,15,3],3),([0,1,0,3,3,15,4],3),([0,1,0,3,3,15,5],3),([0,1,0,3,3,15,7],3),([0,1,0,3,3,15,11],3),([0,1,0,3,3,15,15],3),([0,1,0,3,3,15,19],3),([0,1,0,3,3,15,23],3),([0,1,0,3,3,15,27],3),([0,1,0,3,3,15,31],3),([0,1,0,3,3,15,47],3),([0,1,0,3,3,15,63],3),([0,1,0,3,3,19],3),([0,1,0,3,3,23],3),([0,1,0,3,3,27],3),([0,1,0,3,3,31],3)]
theorem coverG0769 : Covers 6 rootsG0769 keysG0769 := by
  unfold Covers
  decide +kernel

def rootsG0770 : List Node := [([0,1,0,3,4],3),([0,1,0,3,5],3),([0,1,0,3,7],3),([0,1,0,3,11],3),([0,1,0,3,15],3)]
def keysG0770 : List Node := [([0,1,0,3,4],3),([0,1,0,3,5],3),([0,1,0,3,7],3),([0,1,0,3,11],3),([0,1,0,3,15],3)]
theorem coverG0770 : Covers 6 rootsG0770 keysG0770 := by
  unfold Covers
  decide +kernel

def keysB01064 : List Node := (keysG0769 ++ keysG0770)
theorem coverB01064 : Covers 7 [([0,1,0,3],3)] keysB01064 :=
  splitNode ([0,1,0,3],3) (concatenate coverG0769 coverG0770) (by decide +kernel) (by decide +kernel)

def rootsG0771 : List Node := [([0,1,0,4],3),([0,1,0,5],3),([0,1,0,7],3)]
def keysG0771 : List Node := [([0,1,0,4],3),([0,1,0,5],3),([0,1,0,7],3)]
theorem coverG0771 : Covers 7 rootsG0771 keysG0771 := by
  unfold Covers
  decide +kernel

def keysB01066 : List Node := (keysG0768 ++ (keysB01064 ++ keysG0771))
theorem coverB01066 : Covers 8 [([0,1,0],3)] keysB01066 :=
  splitNode ([0,1,0],3) (concatenate coverG0768 (concatenate coverB01064 coverG0771)) (by decide +kernel) (by decide +kernel)

def rootsG0772 : List Node := [([0,1,1,0],0),([0,1,1,0],3),([0,1,1,1],0)]
def keysG0772 : List Node := [([0,1,1,0],0),([0,1,1,0,1],3),([0,1,1,0,3],3),([0,1,1,0,5],3),([0,1,1,0,7],3),([0,1,1,0,8],3),([0,1,1,0,9],3),([0,1,1,0,11],3),([0,1,1,0,13],3),([0,1,1,0,15],3),([0,1,1,1,0],0),([0,1,1,1,0],3),([0,1,1,1,1],0),([0,1,1,1,3],0),([0,1,1,1,5],0),([0,1,1,1,7],0),([0,1,1,1,9],0),([0,1,1,1,11],0),([0,1,1,1,13],0),([0,1,1,1,15],0)]
theorem coverG0772 : Covers 7 rootsG0772 keysG0772 := by
  unfold Covers
  decide +kernel

def rootsG0773 : List Node := [([0,1,1,3,0],0),([0,1,1,3,0],3),([0,1,1,3,1],0)]
def keysG0773 : List Node := [([0,1,1,3,0],0),([0,1,1,3,0,1],3),([0,1,1,3,0,3],3),([0,1,1,3,0,5],3),([0,1,1,3,0,7],3),([0,1,1,3,0,11],3),([0,1,1,3,0,15],3),([0,1,1,3,0,16],3),([0,1,1,3,0,17],3),([0,1,1,3,0,19],3),([0,1,1,3,0,21],3),([0,1,1,3,0,23],3),([0,1,1,3,0,27],3),([0,1,1,3,0,31],3),([0,1,1,3,1],0)]
theorem coverG0773 : Covers 6 rootsG0773 keysG0773 := by
  unfold Covers
  decide +kernel

def rootsG0774 : List Node := [([0,1,1,3,3,0],0),([0,1,1,3,3,0],3),([0,1,1,3,3,1],0),([0,1,1,3,3,3],0),([0,1,1,3,3,5],0),([0,1,1,3,3,7],0),([0,1,1,3,3,11],0)]
def keysG0774 : List Node := [([0,1,1,3,3,0],0),([0,1,1,3,3,0],3),([0,1,1,3,3,1],0),([0,1,1,3,3,3],0),([0,1,1,3,3,5],0),([0,1,1,3,3,7],0),([0,1,1,3,3,11,0],0),([0,1,1,3,3,11,0],3),([0,1,1,3,3,11,1],0),([0,1,1,3,3,11,3],0),([0,1,1,3,3,11,5],0),([0,1,1,3,3,11,7],0),([0,1,1,3,3,11,11],0),([0,1,1,3,3,11,15],0),([0,1,1,3,3,11,19],0),([0,1,1,3,3,11,23],0),([0,1,1,3,3,11,27],0),([0,1,1,3,3,11,31],0),([0,1,1,3,3,11,43],0),([0,1,1,3,3,11,47],0),([0,1,1,3,3,11,59],0),([0,1,1,3,3,11,63],0)]
theorem coverG0774 : Covers 5 rootsG0774 keysG0774 := by
  unfold Covers
  decide +kernel

def rootsG0775 : List Node := [([0,1,1,3,3,15],0),([0,1,1,3,3,19],0),([0,1,1,3,3,23],0),([0,1,1,3,3,27],0),([0,1,1,3,3,31],0)]
def keysG0775 : List Node := [([0,1,1,3,3,15,0],0),([0,1,1,3,3,15,0],3),([0,1,1,3,3,15,1],0),([0,1,1,3,3,15,3],0),([0,1,1,3,3,15,5],0),([0,1,1,3,3,15,7],0),([0,1,1,3,3,15,11],0),([0,1,1,3,3,15,15],0),([0,1,1,3,3,15,19],0),([0,1,1,3,3,15,23],0),([0,1,1,3,3,15,27],0),([0,1,1,3,3,15,31],0),([0,1,1,3,3,15,47],0),([0,1,1,3,3,15,63],0),([0,1,1,3,3,19],0),([0,1,1,3,3,23],0),([0,1,1,3,3,27],0),([0,1,1,3,3,31],0)]
theorem coverG0775 : Covers 5 rootsG0775 keysG0775 := by
  unfold Covers
  decide +kernel

def keysB01071 : List Node := (keysG0774 ++ keysG0775)
theorem coverB01071 : Covers 6 [([0,1,1,3,3],0)] keysB01071 :=
  splitNode ([0,1,1,3,3],0) (concatenate coverG0774 coverG0775) (by decide +kernel) (by decide +kernel)

def rootsG0776 : List Node := [([0,1,1,3,5],0),([0,1,1,3,7],0),([0,1,1,3,11],0)]
def keysG0776 : List Node := [([0,1,1,3,5],0),([0,1,1,3,7,0],0),([0,1,1,3,7,0],3),([0,1,1,3,7,1],0),([0,1,1,3,7,3],0),([0,1,1,3,7,5],0),([0,1,1,3,7,7],0),([0,1,1,3,7,11,0],0),([0,1,1,3,7,11,0],3),([0,1,1,3,7,11,1],0),([0,1,1,3,7,11,3],0),([0,1,1,3,7,11,5],0),([0,1,1,3,7,11,7],0),([0,1,1,3,7,11,11],0),([0,1,1,3,7,11,15],0),([0,1,1,3,7,11,23],0),([0,1,1,3,7,11,31],0),([0,1,1,3,7,11,43],0),([0,1,1,3,7,11,47],0),([0,1,1,3,7,11,63],0),([0,1,1,3,7,15],0),([0,1,1,3,7,23],0),([0,1,1,3,7,31],0),([0,1,1,3,11],0)]
theorem coverG0776 : Covers 6 rootsG0776 keysG0776 := by
  unfold Covers
  decide +kernel

def rootsG0777 : List Node := [([0,1,1,3,15,0],0),([0,1,1,3,15,0],3),([0,1,1,3,15,1],0),([0,1,1,3,15,3],0),([0,1,1,3,15,5],0),([0,1,1,3,15,7],0),([0,1,1,3,15,11],0)]
def keysG0777 : List Node := [([0,1,1,3,15,0],0),([0,1,1,3,15,0],3),([0,1,1,3,15,1],0),([0,1,1,3,15,3],0),([0,1,1,3,15,5],0),([0,1,1,3,15,7],0),([0,1,1,3,15,11],0)]
theorem coverG0777 : Covers 5 rootsG0777 keysG0777 := by
  unfold Covers
  decide +kernel

def rootsG0778 : List Node := [([0,1,1,3,15,15],0)]
def keysG0778 : List Node := [([0,1,1,3,15,15,0],0),([0,1,1,3,15,15,0],3),([0,1,1,3,15,15,1],0),([0,1,1,3,15,15,3],0),([0,1,1,3,15,15,5],0),([0,1,1,3,15,15,7],0),([0,1,1,3,15,15,11],0),([0,1,1,3,15,15,15],0),([0,1,1,3,15,15,31,0],0),([0,1,1,3,15,15,31,0],3),([0,1,1,3,15,15,31,1],0),([0,1,1,3,15,15,31,3],0),([0,1,1,3,15,15,31,5],0),([0,1,1,3,15,15,31,7],0),([0,1,1,3,15,15,31,11],0),([0,1,1,3,15,15,31,15],0),([0,1,1,3,15,15,31,31],0),([0,1,1,3,15,15,31,47],0),([0,1,1,3,15,15,31,63],0),([0,1,1,3,15,15,31,95],0),([0,1,1,3,15,15,31,127],0),([0,1,1,3,15,15,47],0),([0,1,1,3,15,15,63],0)]
theorem coverG0778 : Covers 5 rootsG0778 keysG0778 := by
  unfold Covers
  decide +kernel

def rootsG0779 : List Node := [([0,1,1,3,15,31],0)]
def keysG0779 : List Node := [([0,1,1,3,15,31,0],0),([0,1,1,3,15,31,0],3),([0,1,1,3,15,31,1],0),([0,1,1,3,15,31,3],0),([0,1,1,3,15,31,5],0),([0,1,1,3,15,31,7],0),([0,1,1,3,15,31,11],0),([0,1,1,3,15,31,15],0),([0,1,1,3,15,31,31],0),([0,1,1,3,15,31,63],0)]
theorem coverG0779 : Covers 5 rootsG0779 keysG0779 := by
  unfold Covers
  decide +kernel

def keysB01076 : List Node := (keysG0777 ++ (keysG0778 ++ keysG0779))
theorem coverB01076 : Covers 6 [([0,1,1,3,15],0)] keysB01076 :=
  splitNode ([0,1,1,3,15],0) (concatenate coverG0777 (concatenate coverG0778 coverG0779)) (by decide +kernel) (by decide +kernel)

def keysB01077 : List Node := ((keysG0773 ++ keysB01071) ++ (keysG0776 ++ keysB01076))
theorem coverB01077 : Covers 7 [([0,1,1,3],0)] keysB01077 :=
  splitNode ([0,1,1,3],0) (concatenate (concatenate coverG0773 coverB01071) (concatenate coverG0776 coverB01076)) (by decide +kernel) (by decide +kernel)

def rootsG0780 : List Node := [([0,1,1,5],0),([0,1,1,7],0)]
def keysG0780 : List Node := [([0,1,1,5],0),([0,1,1,7],0)]
theorem coverG0780 : Covers 7 rootsG0780 keysG0780 := by
  unfold Covers
  decide +kernel

def keysB01079 : List Node := (keysG0772 ++ (keysB01077 ++ keysG0780))
theorem coverB01079 : Covers 8 [([0,1,1],0)] keysB01079 :=
  splitNode ([0,1,1],0) (concatenate coverG0772 (concatenate coverB01077 coverG0780)) (by decide +kernel) (by decide +kernel)

def rootsG0781 : List Node := [([0,1,3,0],0),([0,1,3,0],3),([0,1,3,1],0)]
def keysG0781 : List Node := [([0,1,3,0],0),([0,1,3,0,1],3),([0,1,3,0,3],3),([0,1,3,0,7],3),([0,1,3,0,8],3),([0,1,3,0,9],3),([0,1,3,0,11],3),([0,1,3,0,15],3),([0,1,3,1,0],0),([0,1,3,1,0],3),([0,1,3,1,1],0),([0,1,3,1,3],0),([0,1,3,1,7],0),([0,1,3,1,9],0),([0,1,3,1,11],0),([0,1,3,1,15],0)]
theorem coverG0781 : Covers 7 rootsG0781 keysG0781 := by
  unfold Covers
  decide +kernel

def rootsG0782 : List Node := [([0,1,3,3,0],0),([0,1,3,3,0],3),([0,1,3,3,1],0),([0,1,3,3,3],0)]
def keysG0782 : List Node := [([0,1,3,3,0],0),([0,1,3,3,0],3),([0,1,3,3,1],0),([0,1,3,3,3],0)]
theorem coverG0782 : Covers 6 rootsG0782 keysG0782 := by
  unfold Covers
  decide +kernel

def rootsG0783 : List Node := [([0,1,3,3,7,0],0),([0,1,3,3,7,0],3),([0,1,3,3,7,1],0),([0,1,3,3,7,3],0)]
def keysG0783 : List Node := [([0,1,3,3,7,0],0),([0,1,3,3,7,0],3),([0,1,3,3,7,1],0),([0,1,3,3,7,3],0)]
theorem coverG0783 : Covers 5 rootsG0783 keysG0783 := by
  unfold Covers
  decide +kernel

def rootsG0784 : List Node := [([0,1,3,3,7,7,0],0),([0,1,3,3,7,7,0],3),([0,1,3,3,7,7,1],0),([0,1,3,3,7,7,3],0),([0,1,3,3,7,7,7],0),([0,1,3,3,7,7,11],0),([0,1,3,3,7,7,15],0),([0,1,3,3,7,7,23],0),([0,1,3,3,7,7,31],0),([0,1,3,3,7,7,39],0)]
def keysG0784 : List Node := [([0,1,3,3,7,7,0],0),([0,1,3,3,7,7,0],3),([0,1,3,3,7,7,1],0),([0,1,3,3,7,7,3],0),([0,1,3,3,7,7,7],0),([0,1,3,3,7,7,11],0),([0,1,3,3,7,7,15],0),([0,1,3,3,7,7,23],0),([0,1,3,3,7,7,31,0],0),([0,1,3,3,7,7,31,0],3),([0,1,3,3,7,7,31,1],0),([0,1,3,3,7,7,31,3],0),([0,1,3,3,7,7,31,7],0),([0,1,3,3,7,7,31,11],0),([0,1,3,3,7,7,31,15],0),([0,1,3,3,7,7,31,23],0),([0,1,3,3,7,7,31,31],0),([0,1,3,3,7,7,31,39],0),([0,1,3,3,7,7,31,47],0),([0,1,3,3,7,7,31,55],0),([0,1,3,3,7,7,31,63],0),([0,1,3,3,7,7,31,95],0),([0,1,3,3,7,7,31,127],0),([0,1,3,3,7,7,39],0)]
theorem coverG0784 : Covers 4 rootsG0784 keysG0784 := by
  unfold Covers
  decide +kernel

def rootsG0785 : List Node := [([0,1,3,3,7,7,47],0),([0,1,3,3,7,7,55],0),([0,1,3,3,7,7,63],0)]
def keysG0785 : List Node := [([0,1,3,3,7,7,47],0),([0,1,3,3,7,7,55],0),([0,1,3,3,7,7,63],0)]
theorem coverG0785 : Covers 4 rootsG0785 keysG0785 := by
  unfold Covers
  decide +kernel

def keysB01085 : List Node := (keysG0784 ++ keysG0785)
theorem coverB01085 : Covers 5 [([0,1,3,3,7,7],0)] keysB01085 :=
  splitNode ([0,1,3,3,7,7],0) (concatenate coverG0784 coverG0785) (by decide +kernel) (by decide +kernel)

def rootsG0786 : List Node := [([0,1,3,3,7,11],0),([0,1,3,3,7,15],0),([0,1,3,3,7,23],0),([0,1,3,3,7,31],0)]
def keysG0786 : List Node := [([0,1,3,3,7,11],0),([0,1,3,3,7,15],0),([0,1,3,3,7,23],0),([0,1,3,3,7,31,0],0),([0,1,3,3,7,31,0],3),([0,1,3,3,7,31,1],0),([0,1,3,3,7,31,3],0),([0,1,3,3,7,31,7],0),([0,1,3,3,7,31,11],0),([0,1,3,3,7,31,15],0),([0,1,3,3,7,31,23],0),([0,1,3,3,7,31,31],0),([0,1,3,3,7,31,63],0)]
theorem coverG0786 : Covers 5 rootsG0786 keysG0786 := by
  unfold Covers
  decide +kernel

def keysB01087 : List Node := (keysG0783 ++ (keysB01085 ++ keysG0786))
theorem coverB01087 : Covers 6 [([0,1,3,3,7],0)] keysB01087 :=
  splitNode ([0,1,3,3,7],0) (concatenate coverG0783 (concatenate coverB01085 coverG0786)) (by decide +kernel) (by decide +kernel)

def rootsG0787 : List Node := [([0,1,3,3,11],0),([0,1,3,3,15],0)]
def keysG0787 : List Node := [([0,1,3,3,11],0),([0,1,3,3,15],0)]
theorem coverG0787 : Covers 6 rootsG0787 keysG0787 := by
  unfold Covers
  decide +kernel

def keysB01089 : List Node := (keysG0782 ++ (keysB01087 ++ keysG0787))
theorem coverB01089 : Covers 7 [([0,1,3,3],0)] keysB01089 :=
  splitNode ([0,1,3,3],0) (concatenate coverG0782 (concatenate coverB01087 coverG0787)) (by decide +kernel) (by decide +kernel)

def rootsG0788 : List Node := [([0,1,3,7,0],0),([0,1,3,7,0],3),([0,1,3,7,1],0),([0,1,3,7,3],0),([0,1,3,7,7],0)]
def keysG0788 : List Node := [([0,1,3,7,0],0),([0,1,3,7,0],3),([0,1,3,7,1],0),([0,1,3,7,3],0),([0,1,3,7,7,0],0),([0,1,3,7,7,0],3),([0,1,3,7,7,1],0),([0,1,3,7,7,3],0),([0,1,3,7,7,7],0),([0,1,3,7,7,15,0],0),([0,1,3,7,7,15,0],3),([0,1,3,7,7,15,1],0),([0,1,3,7,7,15,3],0),([0,1,3,7,7,15,7],0),([0,1,3,7,7,15,15],0),([0,1,3,7,7,15,23],0),([0,1,3,7,7,15,31],0),([0,1,3,7,7,15,47],0),([0,1,3,7,7,15,63],0),([0,1,3,7,7,23],0),([0,1,3,7,7,31],0)]
theorem coverG0788 : Covers 6 rootsG0788 keysG0788 := by
  unfold Covers
  decide +kernel

def rootsG0789 : List Node := [([0,1,3,7,15,0],0),([0,1,3,7,15,0],3),([0,1,3,7,15,1],0),([0,1,3,7,15,3],0),([0,1,3,7,15,7],0),([0,1,3,7,15,15],0)]
def keysG0789 : List Node := [([0,1,3,7,15,0],0),([0,1,3,7,15,0],3),([0,1,3,7,15,1],0),([0,1,3,7,15,3],0),([0,1,3,7,15,7],0),([0,1,3,7,15,15,0],0),([0,1,3,7,15,15,0],3),([0,1,3,7,15,15,1],0),([0,1,3,7,15,15,3],0),([0,1,3,7,15,15,7],0),([0,1,3,7,15,15,15],0),([0,1,3,7,15,15,31,0],0),([0,1,3,7,15,15,31,0],3),([0,1,3,7,15,15,31,1],0),([0,1,3,7,15,15,31,3],0),([0,1,3,7,15,15,31,7],0),([0,1,3,7,15,15,31,15],0),([0,1,3,7,15,15,31,31],0),([0,1,3,7,15,15,31,47],0),([0,1,3,7,15,15,31,63],0),([0,1,3,7,15,15,31,95],0),([0,1,3,7,15,15,31,127],0),([0,1,3,7,15,15,47],0),([0,1,3,7,15,15,63],0)]
theorem coverG0789 : Covers 5 rootsG0789 keysG0789 := by
  unfold Covers
  decide +kernel

def rootsG0790 : List Node := [([0,1,3,7,15,31],0)]
def keysG0790 : List Node := [([0,1,3,7,15,31,0],0),([0,1,3,7,15,31,0],3),([0,1,3,7,15,31,1],0),([0,1,3,7,15,31,3],0),([0,1,3,7,15,31,7],0),([0,1,3,7,15,31,15],0),([0,1,3,7,15,31,31],0),([0,1,3,7,15,31,63],0)]
theorem coverG0790 : Covers 5 rootsG0790 keysG0790 := by
  unfold Covers
  decide +kernel

def keysB01093 : List Node := (keysG0789 ++ keysG0790)
theorem coverB01093 : Covers 6 [([0,1,3,7,15],0)] keysB01093 :=
  splitNode ([0,1,3,7,15],0) (concatenate coverG0789 coverG0790) (by decide +kernel) (by decide +kernel)

def keysB01094 : List Node := (keysG0788 ++ keysB01093)
theorem coverB01094 : Covers 7 [([0,1,3,7],0)] keysB01094 :=
  splitNode ([0,1,3,7],0) (concatenate coverG0788 coverB01093) (by decide +kernel) (by decide +kernel)

def keysB01095 : List Node := (keysG0781 ++ (keysB01089 ++ keysB01094))
theorem coverB01095 : Covers 8 [([0,1,3],0)] keysB01095 :=
  splitNode ([0,1,3],0) (concatenate coverG0781 (concatenate coverB01089 coverB01094)) (by decide +kernel) (by decide +kernel)

def keysB01096 : List Node := ((keysG0767 ++ keysB01066) ++ (keysB01079 ++ keysB01095))
theorem coverB01096 : Covers 9 [([0,1],0)] keysB01096 :=
  splitNode ([0,1],0) (concatenate (concatenate coverG0767 coverB01066) (concatenate coverB01079 coverB01095)) (by decide +kernel) (by decide +kernel)

def keysB01097 : List Node := (keysB00040 ++ (keysB01059 ++ keysB01096))
theorem coverB01097 : Covers 10 [([0],0)] keysB01097 :=
  splitNode ([0],0) (concatenate coverB00040 (concatenate coverB01059 coverB01096)) (by decide +kernel) (by decide +kernel)
end NOTTKernel
