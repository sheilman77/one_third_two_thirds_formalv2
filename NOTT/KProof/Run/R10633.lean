import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028556450658,[],[[38744023472600000,7,6,7],[1662359448201000000000,5,7,8],[1125597652740000,28,5,7,3],[16688202758995000000,32,8,200,1849,9245,3],[31729389620000000,1,0],[31729389620000000,1,1],[31729389620000000,1,2],[31729389620000000,1,3],[31729389620000000,1,4],[31729389620000000,1,5],[31729389620000000,1,6],[31729389620000000,1,7],[31729389620000000,1,8]]⟩
def wire : List Int := (([9,7,-28211358238677,17,0,0,0,3366197002456,0,0,1,1,0,3363024063494,0,1,0,3172938962,2,1,0,3363024063494,0,1,0,3172938962,3,2,1,3359851124532,0,2,2,6345877924,1,6345877924,5,2,1,3359851124532,0,1,1,6345877924,7,3,1,3356678185570] ++ [0,2,5,9518816886,3,9518816886,15,4,1,3353505246608,0,1,7,12691755848,31,5,1,5975674459259,0,1,15,-13110846063255,47,5,1,2224734654906,0,1,15,5643852958510,63,6,1,4846903867557,0,2,47,-15733015275906,31,6772623550212,95,6,1,1135116469626,0,1,31,29043347937798]) ++ ([127,7,1,6345877924,0,2,95,7901394141914,63,33883905927431,159,6,1,7647782623895,0,1,31,-10032648987816,191,7,1,6519012032193,0,2,159,7901394141914,63,-11704757152452,223,7,1,2807224634262,0,2,159,33883905927431,95,-11704757152452,255,8,1,1678454042560,0,3,223,9030164733616,191,38724463917064] ++ [127,-13376865317088,511,9,1,0,0,1,255,15106086383040]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,511],17,511,-28211358238677,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3366197002456,0,25555694065607,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3363024063494,0,25552521126645,[(0, 3172938962)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,511]⟩] [⟨2,3363024063494,0,25552521126645,[(0, 3172938962)],[2,3,7,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3359851124532,0,25546175248721,[(2, 6345877924),(1, 6345877924)],[3,7,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3359851124532,0,25546175248721,[(1, 6345877924)],[5,7,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3356678185570,0,25536656431835,[(5, 9518816886),(3, 9518816886)],[7,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3353505246608,0,25523964675987,[(7, 12691755848)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5975674459259,0,38673963145664,[(15, -13110846063255)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,2224734654906,0,19880111717477,[(15, 5643852958510)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4846903867557,0,35613126993383,[(47, -15733015275906),(31, 6772623550212)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1135116469626,0,9630615207866,[(31, 29043347937798)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6345877924,0,1729221065952,[(95, 7901394141914),(63, 33883905927431)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,7647782623895,0,58020157044087,[(31, -10032648987816)],[159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6519012032193,0,53830550300104,[(159, 7901394141914),(63, -11704757152452)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2807224634262,0,24136251116656,[(159, 33883905927431),(95, -11704757152452)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1678454042560,0,15106086383040,[(223, 9030164733616),(191, 38724463917064),(127, -13376865317088)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 15106086383040)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(16, 24, 73734792401565),(15, 24, -288811280791395),(14, 6, -124173306298989),(13, 9, -418853659775013),(12, 3, -153969371700384),(11, 9, -28093690518873),(10, 3, -36741380923542),(9, 6, -218359927585659),(8, 3, -67607327671641),(7, 3, -123871424736936),(6, 3, -84538886547171),(5, 3, -84576961814715),(4, 1, -28201839421791),(3, 2, -56403678843582),(2, 1, -28208185299715),(1, 1, -28208185299715),(0, 1, -28211358238677)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10633

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10633

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10633

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10633

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10633

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10633

namespace NOTTKernel.R10633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10633
