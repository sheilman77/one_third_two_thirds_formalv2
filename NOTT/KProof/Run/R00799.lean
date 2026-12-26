import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002567464361,[],[[515900051655700000,0,1,2],[289541031112000000,0,3,4],[130749583572800000,0,5,6],[31904666829750000000,25,6,20,157],[3667806230000000,1,0],[3667806230000000,1,1],[3667806230000000,1,2],[3667806230000000,1,3],[3667806230000000,1,4],[3667806230000000,1,5],[3667806230000000,1,6]]⟩
def wire : List Int := (([7,4,-8146862564827,24,0,0,0,640660800956,0,0,1,1,1,640294020333,0,1,0,366780623,2,1,1,640294020333,0,1,0,366780623,3,2,1,639927239710,0,2,2,733561246,1,733561246,5,2,1,639927239710,0,1,1,5159734077803,7,3,1,639560459087] ++ [0,2,5,1100341869,3,1100341869,9,2,1,639927239710,0,1,1,733561246,11,3,1,639560459087,0,2,9,1100341869,3,1100341869,13,3,1,639560459087,0,2,9,5160100858426,5,1100341869,15,4,1,639193678464,0,3,13,1467122492,11,1467122492,7,1467122492,21,3]) ++ ([1,639560459087,0,1,5,2896510652989,23,4,1,639193678464,0,2,21,1467122492,7,2896877433612,29,4,1,639193678464,0,2,21,1467122492,13,1467122492,31,5,1,638826897841,0,3,29,1833903115,23,1833903115,15,1833903115,39,4,1,639193678464,0,1,7,1467122492,47,5] ++ ([1,638826897841,0,2,39,1833903115,15,1833903115,55,5,1,638826897841,0,2,39,2897244214235,23,1833903115,63,6,1,638460117218,0,3,55,2200683738,47,2200683738,31,2200683738,85,4,1,1100341869,0,1,21,3861336304600,87,5,1,733561246,0,2,85,1833903115,23,4499796421818] ++ [93,5,1,733561246,0,2,85,1833903115,29,4499796421818,95,6,1,366780623,0,3,93,2200683738,87,2200683738,31,5138256539036,119,6,1,366780623,0,2,87,2200683738,55,3830760703308,127,7,1,0,0,3,119,2567464361,95,2567464361,63,4469220820526])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127],24,127,-8146862564827,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,640660800956,0,4476923213609,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127]⟩] [⟨1,640294020333,0,4476556432986,[(0, 366780623)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127]⟩]) (HAppend.hAppend [⟨2,640294020333,0,4476556432986,[(0, 366780623)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,639927239710,0,4475822871740,[(2, 733561246),(1, 733561246)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,639927239710,0,4475822871740,[(1, 5159734077803)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,639560459087,0,4474722529871,[(5, 1100341869),(3, 1100341869)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,639927239710,0,4475822871740,[(1, 733561246)],[9,11,13,15,29,31,47,63,93,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,639560459087,0,4474722529871,[(9, 1100341869),(3, 1100341869)],[11,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,639560459087,0,4474722529871,[(9, 5160100858426),(5, 1100341869)],[13,15,29,31,47,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,639193678464,0,4473255407379,[(13, 1467122492),(11, 1467122492),(7, 1467122492)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,639560459087,0,3836629193276,[(5, 2896510652989)],[21,23,29,31,55,63,85,87,93,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,639193678464,0,3835162070784,[(21, 1467122492),(7, 2896877433612)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,639193678464,0,4473255407379,[(21, 1467122492),(13, 1467122492)],[29,31,63,93,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,638826897841,0,4471421504264,[(29, 1833903115),(23, 1833903115),(15, 1833903115)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,639193678464,0,4473255407379,[(7, 1467122492)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,638826897841,0,4471421504264,[(39, 1833903115),(15, 1833903115)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,638826897841,0,3833328167669,[(39, 2897244214235),(23, 1833903115)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,638460117218,0,4469220820526,[(55, 2200683738),(47, 2200683738),(31, 2200683738)],[63,127]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1100341869,0,6602051214,[(21, 3861336304600)],[85,87,93,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,733561246,0,4768148099,[(85, 1833903115),(23, 4499796421818)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,733561246,0,4768148099,[(85, 1833903115),(29, 4499796421818)],[93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,366780623,0,2567464361,[(93, 2200683738),(87, 2200683738),(31, 5138256539036)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,366780623,0,2567464361,[(87, 2200683738),(55, 3830760703308)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 2567464361),(95, 2567464361),(63, 4469220820526)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119]⟩
def initial : Sparse.Cells := [(23, 69, 40831406958907),(22, 12, 16680644165764),(21, 24, 33036401184546),(20, 4, 11215136004757),(19, 5, 11098968084781),(18, 1, 3771085251188),(17, 33, -156462354185757),(16, 7, -21244652260863),(15, 11, -68918967344074),(14, 3, -19270583759234),(13, 15, -66371357144174),(12, 3, -6057172415000),(11, 4, -10673136756794),(10, 1, -90251053412),(9, 8, -49668556519105),(8, 2, -5971322729064),(7, 3, -24433985643267),(6, 1, -8145762222958),(5, 3, -19274985126710),(4, 1, -2986761706401),(3, 2, -16291524445916),(2, 1, -8146495784204),(1, 1, -8146495784204),(0, 1, -8146862564827)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,39,[]⟩,⟨3,25,[]⟩,⟨5,6,[]⟩]
def batchB004 : List Choice := [⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,9,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R00799

namespace NOTTKernel.R00799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00799
