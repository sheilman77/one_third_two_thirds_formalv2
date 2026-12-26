module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06626
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054619521775,[],[[34068106345290000,7,4,5],[1844553382007000000000,5,5,6],[1593189365471000,12,3,5],[157772330899650000000,25,6,20,157],[78027888250000000,1,0],[78027888250000000,1,1],[78027888250000000,1,2],[78027888250000000,1,3],[78027888250000000,1,4],[78027888250000000,1,5],[78027888250000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,8,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06626

namespace NOTTKernel.R06627
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053749706402,[],[[34135628810960000,7,4,5],[1907122060967000000000,5,5,6],[1586437118904000,12,3,5],[154643896951650000000,25,6,20,157],[76785294860000000,1,0],[76785294860000000,1,1],[76785294860000000,1,2],[76785294860000000,1,3],[76785294860000000,1,4],[76785294860000000,1,5],[76785294860000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,8,[]⟩,⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06627

namespace NOTTKernel.R06628
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037546937540,[],[[26962759930590000,7,4,5],[1929823046375000000000,5,5,6],[2303724006941000,12,3,5],[153508847681250000000,25,6,20,157],[53638482200000000,1,0],[53638482200000000,1,1],[53638482200000000,1,2],[53638482200000000,1,3],[53638482200000000,1,4],[53638482200000000,1,5],[53638482200000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,14,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,11,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06628

namespace NOTTKernel.R06629
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,5,53],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032225365466,[],[[33076831983970000,7,4,5],[2192304113656000000000,5,5,6],[1692316801603000,12,3,5],[140384794317200000000,25,6,20,157],[46036236380000000,1,0],[46036236380000000,1,1],[46036236380000000,1,2],[46036236380000000,1,3],[46036236380000000,1,4],[46036236380000000,1,5],[46036236380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,4,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,5,53],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06629

namespace NOTTKernel.R06630
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032229847853,[],[[32880702535000000,7,4,5],[2160094718962000000000,5,5,6],[1711929746500000,12,3,5],[141995264051900000000,25,6,20,157],[46042639790000000,1,0],[46042639790000000,1,1],[46042639790000000,1,2],[46042639790000000,1,3],[46042639790000000,1,4],[46042639790000000,1,5],[46042639790000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,4,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06630

namespace NOTTKernel.R06631
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024591268604,[],[[24822388165760000,7,4,5],[1862153823327000000000,5,5,6],[2517761183424000,12,3,5],[156892308833650000000,25,6,20,157],[35130383720000000,1,0],[35130383720000000,1,1],[35130383720000000,1,2],[35130383720000000,1,3],[35130383720000000,1,4],[35130383720000000,1,5],[35130383720000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,16,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,11,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06631
