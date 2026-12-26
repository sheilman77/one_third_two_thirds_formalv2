import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028110758160,[],[[409174808412400000,0,6,7],[186182595545900000,4,5,6],[19495901979360000,7,6,7],[104841788124050000000,25,7,20,173],[35138447700000000,1,0],[35138447700000000,1,1],[35138447700000000,1,2],[35138447700000000,1,3],[35138447700000000,1,4],[35138447700000000,1,5],[35138447700000000,1,6],[35138447700000000,1,7]]⟩
def wire : List Int := (([8,1,-17888105007229,26,0,0,0,2124946520639,0,0,1,1,1,2121432675869,0,1,0,3513844770,2,1,1,2606003319566,0,1,0,-481056798927,3,2,1,2602489474796,0,2,2,7027689540,1,-962113597854,5,2,1,2117918831099,0,1,1,7027689540,7,3,1,2598975630026] ++ ([0,2,5,-1443170396781,3,10541534310,11,3,1,2598975630026,0,1,3,10541534310,15,4,1,2731002714814,0,2,11,-528108339152,7,-528108339152,21,3,1,2114404986329,0,1,5,10541534310,23,4,1,2595461785256,0,2,21,-1924227195708,7,14055379080,31,5,1,2863029799602,0,2] ++ [23,-1337840071730,15,-660135423940,47,5,1,730121985028,0,1,15,10004403648930,63,6,1,862149069816,0,2,47,-792162508728,31,12005284378716,95,6,1,2151640139101,0,1,31,4268337963006,127,7,1,150759409315,0,2,95,14006165108502,63,4979727623507,130,2,1,2455243910251,0,1,2,4393266902754])) ++ ([131,3,1,2451730065481,0,2,130,10541534310,3,4544026312069,135,4,1,2448216220711,0,2,131,14055379080,7,4694785721384,139,4,1,2448216220711,0,2,131,14055379080,11,4694785721384,143,5,1,2580243305499,0,3,139,-660135423940,135,-660135423940,15,4845545130699,151,5,1,2444702375941,0,2] ++ ([135,17569223850,23,4845545130699,159,6,1,2712270390287,0,3,151,-1605408086076,143,-792162508728,31,4996304540014,175,6,1,579362575713,0,2,143,12005284378716,47,4996304540014,191,7,1,711389660501,0,3,175,-924189593516,159,14006165108502,63,5147063949329,223,7,1,2000880729786,0,2,159,4979727623507,95,1055315865205] ++ [255,8,1,0,0,3,223,16007045838288,191,5691117284008,127,1206075274520])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,130,131,135,139,143,151,159,175,191,223,255],26,255,-17888105007229,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2124946520639,0,13437306836606,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,130,131,135,139,143,151,159,175,191,223,255]⟩] [⟨1,2121432675869,0,13433792991836,[(0, 3513844770)],[1,3,5,7,11,15,21,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,2606003319566,0,14887504922927,[(0, -481056798927)],[2,3,7,11,15,23,31,47,63,95,127,130,131,135,139,143,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,2602489474796,0,14880477233387,[(2, 7027689540),(1, -962113597854)],[3,7,11,15,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2117918831099,0,13426765302296,[(1, 7027689540)],[5,7,15,21,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2598975630026,0,14869935699077,[(5, -1443170396781),(3, 10541534310)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2598975630026,0,14869935699077,[(3, 10541534310)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2731002714814,0,15398044038229,[(11, -528108339152),(7, -528108339152)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2114404986329,0,14929020009305,[(5, 10541534310)],[21,23,31,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2595461785256,0,16853247205013,[(21, -1924227195708),(7, 14055379080)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2863029799602,0,18191087276743,[(23, -1337840071730),(15, -660135423940)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,730121985028,0,5393640389299,[(15, 10004403648930)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,862149069816,0,6185802898027,[(47, -792162508728),(31, 12005284378716)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2151640139101,0,15212240383022,[(31, 4268337963006)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,150759409315,0,1206075274520,[(95, 14006165108502),(63, 4979727623507)],[127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,2455243910251,0,16136673558658,[(2, 4393266902754)],[130,131,135,139,143,151,159,175,191,223,255]⟩] [⟨16,2451730065481,0,16126132024348,[(130, 10541534310),(3, 4544026312069)],[131,135,139,143,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,2448216220711,0,16112076645268,[(131, 14055379080),(7, 4694785721384)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,2448216220711,0,16112076645268,[(131, 14055379080),(11, 4694785721384)],[139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,2580243305499,0,16772212069208,[(139, -660135423940),(135, -660135423940),(15, 4845545130699)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,2444702375941,0,18091874306434,[(135, 17569223850),(23, 4845545130699)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2712270390287,0,19697282392510,[(151, -1605408086076),(143, -792162508728),(31, 4996304540014)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,579362575713,0,4766927690492,[(143, 12005284378716),(47, 4996304540014)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,711389660501,0,5691117284008,[(175, -924189593516),(159, 14006165108502),(63, 5147063949329)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,2000880729786,0,16007045838288,[(159, 4979727623507),(95, 1055315865205)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 16007045838288),(191, 5691117284008),(127, 1206075274520)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,130,131,135,139,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(25, 137, 377459101429227),(24, 44, -498970281239503),(23, 70, -183464473182940),(22, 21, -62929511218509),(21, 35, -539927235252363),(20, 10, -141238082807690),(19, 16, -233680815040607),(18, 5, -69842157850184),(17, 6, -84468105998500),(16, 3, -42086139621883),(15, 1, -13975894903402),(14, 23, -70534102227522),(13, 9, -142831355596730),(12, 14, -123474419336408),(11, 5, -46314768937428),(10, 9, -181246397263784),(9, 4, -76257572675086),(8, 1, -17867021938609),(7, 5, -96336787182078),(6, 2, -37187755808309),(5, 3, -56508489678009),(4, 1, -17877563472919),(3, 2, -37208838876929),(2, 1, -18369161806156),(1, 1, -17884591162459),(0, 1, -17888105007229)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨11,8,[7]⟩,⟨15,11,[9,10]⟩,⟨21,7,[6]⟩,⟨23,6,[5]⟩,⟨31,6,[4,5]⟩]
def batchB010 : List Choice := [⟨47,62,(steps [(4,53,0,27043217640577936964910951257461)])⟩,⟨63,24,[1,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,19,20,21,22,23]⟩,⟨95,7,[2,3,4,5,6]⟩]
def batchB013 : List Choice := [⟨127,12,[1,2,3,4,5,6,7,8,9,10,11]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB010 batchB013))⟩
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB010 passB013))
end NOTTKernel.R07238

namespace NOTTKernel.R07238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07238
