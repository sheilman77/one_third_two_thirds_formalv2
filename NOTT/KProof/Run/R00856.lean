import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,1,39],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111112,[],[[307942420129800000,0,4,6],[16207098668400000,3,3,4,3],[33792524060090000,7,4,5],[17054992188780000000,1,6],[1689626203005000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def wire : List Int := (([7,3,-13847167715808,26,0,0,0,1800737314114,0,0,1,1,1,4329476288522,0,1,0,-2528738974408,2,1,1,1784864298241,0,1,0,15873015873,3,2,1,4313603272649,0,2,2,-5057477948816,1,31746031746,5,2,1,4313603272649,0,1,1,31746031746,7,3,1,4297730256776] ++ ([0,2,5,47619047619,3,47619047619,9,2,1,4136459684204,0,1,1,386033208636,11,3,1,4120586668331,0,2,9,47619047619,3,579049812954,13,3,1,4120586668331,0,2,9,47619047619,5,579049812954,15,4,1,4104713652458,0,3,13,63492063492,11,63492063492,7,772066417272,23,4] ++ [1,224762636065,0,1,7,16291870482844,31,5,1,31746031747,0,2,23,965083021590,15,20364838103555,33,2,1,4313603272648,0,1,1,31746031748,35,3,1,4297730256775,0,2,33,47619047619,3,47619047622,37,3,1,4297730256775,0,2,33,47619047619,5,47619047622,39,4,1,4281857240902])) ++ ([0,3,37,63492063492,35,63492063492,7,63492063496,41,3,1,4120586668330,0,2,33,579049812954,9,47619047622,43,4,1,4104713652457,0,3,41,63492063492,35,772066417272,11,63492063496,45,4,1,4104713652457,0,3,41,63492063492,37,772066417272,13,63492063496,47,5,1,4088840636584,0,4] ++ ([45,79365079365,43,79365079365,39,965083021590,15,79365079370,55,5,1,208889620191,0,2,39,20364838103555,23,79365079370,63,6,1,15873015873,0,3,55,1158099625908,47,24437805724266,31,95238095244,103,5,1,4265984225029,0,1,39,3158789280663,111,6,1,4072967620711,0,2,103,1158099625908,47,3174662296536] ++ [119,6,1,193016604318,0,2,103,24437805724266,55,95238095238,127,7,1,0,0,3,119,1351116230226,111,28510773344977,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,103,111,119,127],26,127,-13847167715808,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1800737314114,0,12469316825465,[],[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,4329476288522,0,17542667790154,[(0, -2528738974408)],[1,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,103,111,119,127]⟩] [⟨2,1784864298241,0,12453443809592,[(0, 15873015873)],[2,3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,4313603272649,0,17510921758408,[(2, -5057477948816),(1, 31746031746)],[3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4313603272649,0,17510921758408,[(1, 31746031746)],[5,7,13,15,23,31,37,39,45,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4297730256776,0,17463302710789,[(5, 47619047619),(3, 47619047619)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4136459684204,0,20682298421021,[(1, 386033208636)],[9,11,13,15,31,41,43,45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4120586668331,0,20634679373402,[(9, 47619047619),(3, 579049812954)],[11,15,31,43,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4120586668331,0,20634679373402,[(9, 47619047619),(5, 579049812954)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4104713652458,0,20571187309910,[(13, 63492063492),(11, 63492063492),(7, 772066417272)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,224762636065,0,1171432227945,[(7, 16291870482844)],[23,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,31746031747,0,206349206355,[(23, 965083021590),(15, 20364838103555)],[31,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,4313603272648,0,21745159951685,[(1, 31746031748)],[33,35,37,39,41,43,45,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4297730256775,0,21697540904066,[(33, 47619047619),(3, 47619047622)],[35,39,43,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4297730256775,0,21697540904066,[(33, 47619047619),(5, 47619047622)],[37,39,45,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,4281857240902,0,21634048840574,[(37, 63492063492),(35, 63492063492),(7, 63492063496)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4120586668330,0,24691773978234,[(33, 579049812954),(9, 47619047622)],[41,43,45,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4104713652457,0,24628281914742,[(41, 63492063492),(35, 772066417272),(11, 63492063496)],[43,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,4104713652457,0,24628281914742,[(41, 63492063492),(37, 772066417272),(13, 63492063496)],[45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4088840636584,0,24548916835377,[(45, 79365079365),(43, 79365079365),(39, 965083021590),(15, 79365079370)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,208889620191,0,1269210737019,[(39, 20364838103555),(23, 79365079370)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,15873015873,0,111111111111,[(55, 1158099625908),(47, 24437805724266),(31, 95238095244)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,4265984225029,0,25788921954492,[(39, 3158789280663)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4072967620711,0,28510773344977,[(103, 1158099625908),(47, 3174662296536)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,193016604318,0,1351116230226,[(103, 24437805724266),(55, 95238095238)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 1351116230226),(111, 28510773344977),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(25, 109, 1065993388116325),(24, 19, 112511313060480),(23, 38, -485925338640099),(22, 8, -109683306114105),(21, 52, 324549040434752),(20, 11, 25644554332839),(19, 30, -480746698429338),(18, 6, -94209712692126),(17, 8, -130525030648284),(16, 2, -31707365279472),(15, 8, -134953620359409),(14, 2, -32593083221697),(13, 3, -51434236822826),(12, 1, -16344160658468),(11, 11, 32730297870599),(10, 3, -2558625374302),(9, 8, -130525030648309),(8, 2, -31707365279477),(7, 3, -50017088115274),(6, 1, -15989873481580),(5, 3, -51434236822834),(4, 1, -16344160658470),(3, 2, -35232933307221),(2, 1, -13831294699935),(1, 1, -16375906690216),(0, 1, -13847167715808)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00856

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00856

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00856

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00856

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00856

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00856

namespace NOTTKernel.R00856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,1,39],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00856
