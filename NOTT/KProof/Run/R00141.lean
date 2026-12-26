import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,55],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003861619314,[],[[440609352687900000,0,2,3],[300441757855100000,0,3,4],[244145821405200000,0,4,5],[1485823404200000000,1,6],[5516599020000000,1,0],[5516599020000000,1,1],[5516599020000000,1,2],[5516599020000000,1,3],[5516599020000000,1,4],[5516599020000000,1,5]]⟩
def wire : List Int := (([7,3,-4545836940569,20,0,0,0,151892299832,0,0,1,1,1,151340639930,0,1,0,551659902,2,1,1,151340639930,0,1,0,551659902,3,2,1,150788980028,0,2,2,1103319804,1,1103319804,5,2,1,150788980028,0,1,1,1103319804,7,3,1,150237320126] ++ [0,2,5,1654979706,3,1654979706,8,1,1,151340639930,0,1,0,4406645186781,9,2,1,150788980028,0,2,8,1103319804,1,4407196846683,10,2,1,150788980028,0,2,8,1103319804,2,4407196846683,11,3,1,150237320126,0,3,10,1654979706,9,1654979706,3,4407748506585,13,3]) ++ ([1,150237320126,0,2,9,1654979706,5,1654979706,15,4,1,149685660224,0,3,13,2206639608,11,2206639608,7,2206639608,23,4,1,149685660224,0,1,7,3006624218159,31,5,1,149134000322,0,2,23,2758299510,15,2758299510,39,4,1,149685660224,0,1,7,2443664853660,47,5] ++ [1,149134000322,0,2,39,2758299510,15,2444216513562,55,5,1,149134000322,0,2,39,3007175878061,23,2758299510,63,6,1,148582340420,0,3,55,3309959412,47,3309959412,31,3309959412,119,6,1,551659902,0,1,55,891494042520,127,7,1,0,0,2,119,3861619314,63,1040076382940]))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,119,127],20,127,-4545836940569,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,151892299832,0,1051661240882,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,119,127]⟩] [⟨1,151340639930,0,1051109580980,[(0, 551659902)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,151340639930,0,1051109580980,[(0, 551659902)],[2,3,7,10,11,15,23,31,39,47,55,63,119,127]⟩] [⟨3,150788980028,0,1050006261176,[(2, 1103319804),(1, 1103319804)],[3,7,11,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,150788980028,0,1050006261176,[(1, 1103319804)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,150237320126,0,1048351281470,[(5, 1654979706),(3, 1654979706)],[7,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,151340639930,0,1051109580980,[(0, 4406645186781)],[8,9,10,11,13,15,31,47,63,127]⟩] [⟨7,150788980028,0,1050006261176,[(8, 1103319804),(1, 4407196846683)],[9,11,13,15,31,47,63,127]⟩]) (HAppend.hAppend [⟨8,150788980028,0,1050006261176,[(8, 1103319804),(2, 4407196846683)],[10,11,15,31,47,63,127]⟩] [⟨9,150237320126,0,1048351281470,[(10, 1654979706),(9, 1654979706),(3, 4407748506585)],[11,15,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,150237320126,0,1048351281470,[(9, 1654979706),(5, 1654979706)],[13,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,149685660224,0,1046144641862,[(13, 2206639608),(11, 2206639608),(7, 2206639608)],[15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,149685660224,0,898113961344,[(7, 3006624218159)],[23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,149134000322,0,1043386342352,[(23, 2758299510),(15, 2758299510)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,149685660224,0,1046144641862,[(7, 2443664853660)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,149134000322,0,1043386342352,[(39, 2758299510),(15, 2444216513562)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,149134000322,0,895355661834,[(39, 3007175878061),(23, 2758299510)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,148582340420,0,1040076382940,[(55, 3309959412),(47, 3309959412),(31, 3309959412)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨18,551659902,0,3861619314,[(55, 891494042520)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 3861619314),(63, 1040076382940)],[127]⟩])))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(19, 42, 19190819133459),(18, 6, 3474472116348),(17, 36, -21749572484613),(16, 6, -1874492138772),(15, 15, 3807190795227),(14, 3, -6296586382491),(13, 15, -23801429679900),(12, 3, -4607708288994),(11, 12, -19235095883556),(10, 3, -4815393889713),(9, 6, -818600725668),(8, 2, -276176867968),(7, 2, -276176867968),(6, 1, -139191753788),(5, 3, -13627580943471),(4, 1, -4544181960863),(3, 2, -9088363921726),(2, 1, -4545285280667),(1, 1, -4545285280667),(0, 1, -4545836940569)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,121,[]⟩]
def batchB001 : List Choice := [⟨2,47,[]⟩,⟨3,29,[]⟩]
def batchB003 : List Choice := [⟨5,51,[]⟩,⟨7,18,[]⟩,⟨8,0,[]⟩,⟨9,5,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩]
def batchB010 : List Choice := [⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 15478441390991081742168983985146286381709262149333056088226989580949813672242770231055355166833962540776772620198121036377619274598392642323001394835507661060198045891056269053049176872771552275066638143103172827471634910357819561085316615594971978779470736193944984990480565190028319096175432725642027590477194922165280817266392802353111137314672127676543735092023371121571776202290574480774750770488695285883115694880664829254358454631779315331226577879196025127517084413103196731032517951335478702698139712829445802885139)] 11 50644550075441028363776538412324865)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 50220847354688905002465491184529010843547470794386799596416173919096329378132665730305420624039098406912755330722643096651607324870859986054777826009657567222041454250269727066026522874746998157693259096576747066838402404756085201904179233423000601560144946820226995453269869304385692913079979229093894595249677159637873888639918442606340276207230264118712739166396704207701352155602015249731518483)] 1 39),(Sparse.frame 127 [(562949953421312, 16, 15478441390991081742168983985146286381709262149333056088226989580949813672242770231055355166833962540776772620198121036377619274598392642323001394835507661060198045891056269053049176872771552275066638143103172827471634910357819561085316615594971978779470736193944984990480565190028319096175432725642027590477194922165280817266392802353111137314672127676543735092023371121571776202290574480774750770488695285883115694880664829254358454631779315331226577879196025127517084413103196731032517951335478702698139712829445802885139)] 8 5895801595812783153235975)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 121 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB010))
end NOTTKernel.R00141

namespace NOTTKernel.R00141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,55],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00141
