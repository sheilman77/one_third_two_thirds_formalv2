import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008527748006,[],[[218067744711200000,0,1,2],[183278434096900000,0,4,5],[119730764238400000,4,1,2],[23946152847680000,7,2,3],[1197307642384000000000,5,3,5],[59865382119200000000,25,6,20,157],[12182497150000000,1,0],[12182497150000000,1,1],[12182497150000000,1,2],[12182497150000000,1,3],[12182497150000000,1,4],[12182497150000000,1,5],[12182497150000000,1,6]]⟩
def wire : List Int := (([7,4,-9520466906469,18,0,0,0,1292999386752,0,0,1,1,1,3171434404817,0,1,0,-1878435018065,2,1,1,7309498288,0,1,0,1285689888464,3,2,1,1885744516353,0,2,2,-3756870036130,1,2571379776928,5,2,1,1290562887324,0,1,1,5942420482098,7,3,1,4872998860] ++ [0,2,5,3857069665392,3,5642614552479,9,2,1,3170216155102,0,1,1,2436499430,11,3,1,1884526266638,0,2,9,3857069665392,3,3654749145,13,3,1,1289344637609,0,2,9,7823291999591,5,3654749145,15,4,1,3654749145,0,3,13,5142759553856,11,7523486069972,7,4872998860,21,3]) ++ ([1,1289344637609,0,1,5,3654749145,23,4,1,3654749145,0,2,21,5142759553856,7,4872998860,29,4,1,1288126387894,0,2,21,4872998860,13,4872998860,31,5,1,2436499430,0,3,29,6428449442320,23,6091248575,15,6091248575,47,5,1,1199744141814,0,1,15,-4147662622376,63,6] ++ [1,1198525892099,0,2,47,7309498290,31,-7176536356014,111,6,1,1218249715,0,1,47,7191155352594,127,7,1,0,0,2,111,8527748005,63,8389681244693]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,111,127],18,127,-9520466906469,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1292999386752,0,4395543540927,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,111,127]⟩] [⟨1,3171434404817,0,9438103465521,[(0, -1878435018065)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,7309498288,0,3109853652463,[(0, 1285689888464)],[2,3,7,11,15,23,31,47,63,111,127]⟩] [⟨3,1885744516353,0,6866723688593,[(2, -3756870036130),(1, 2571379776928)],[3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1290562887324,0,5081178801506,[(1, 5942420482098)],[5,7,13,15,21,23,29,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4872998860,0,1224109136114,[(5, 3857069665392),(3, 5642614552479)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3170216155102,0,12599791872618,[(1, 2436499430)],[9,11,13,15,29,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1884526266638,0,8742722207226,[(9, 3857069665392),(3, 3654749145)],[11,15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1289344637609,0,6361995691110,[(9, 7823291999591),(5, 3654749145)],[13,15,29,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3654749145,0,1219236137254,[(13, 5142759553856),(11, 7523486069972),(7, 4872998860)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1289344637609,0,6361995691110,[(5, 3654749145)],[21,23,29,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3654749145,0,1219236137254,[(21, 5142759553856),(7, 4872998860)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1288126387894,0,7641594330999,[(21, 4872998860),(13, 4872998860)],[29,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2436499430,0,1213144888679,[(29, 6428449442320),(23, 6091248575),(15, 6091248575)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1199744141814,0,7199683100599,[(15, -4147662622376)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1198525892099,0,8389681244693,[(47, 7309498290),(31, -7176536356014)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,1218249715,0,8527748005,[(47, 7191155352594)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 8527748005),(63, 8389681244693)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,111]⟩
def initial : Sparse.Cells := [(17, 31, 23153364173730),(16, 8, 8707930700158),(15, 23, -178585457138407),(14, 8, -48821312120594),(13, 15, -22174575663923),(12, 3, -14464207815515),(11, 4, -11428800016682),(10, 1, -5452826693291),(9, 8, -15640011141586),(8, 2, -9026000118804),(7, 3, -28351255463163),(6, 1, -11396465425104),(5, 3, -11133351873827),(4, 1, -5456481442436),(3, 2, -20819169201741),(2, 1, -8234777018005),(1, 1, -11398901924534),(0, 1, -9520466906469)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩]
def batchB001 : List Choice := [⟨2,88,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩,⟨5,22,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,4,[]⟩]
def batchB009 : List Choice := [⟨21,4,[]⟩,⟨23,4,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB009))
end NOTTKernel.R00823

namespace NOTTKernel.R00823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00823
