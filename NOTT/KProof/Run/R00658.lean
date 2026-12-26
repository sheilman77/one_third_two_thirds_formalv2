import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,13,77],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011411249056,[],[[219590052603000000,4,5,6],[74813093713000000000,5,3,6],[2804099473970000,12,4,6],[246259345314350000000,25,7,20,173],[14264061320000000,1,0],[14264061320000000,1,1],[14264061320000000,1,2],[14264061320000000,1,3],[14264061320000000,1,4],[14264061320000000,1,5],[14264061320000000,1,6],[14264061320000000,1,7]]⟩
def wire : List Int := (([8,4,-37989276812110,28,0,0,0,4936598155341,0,0,1,1,1,5009984842922,0,1,0,-73386687581,2,1,1,4935171749209,0,1,0,1426406132,3,2,1,5008558436790,0,2,2,-146773375162,1,2852812264,5,2,1,5008558436790,0,1,1,2852812264,7,3,1,5166993588953] ++ ([0,2,5,-475305456489,3,-475305456489,9,2,1,4858932249364,0,1,1,302105187116,11,3,1,4857505843232,0,2,9,4279218396,3,453157780674,13,3,1,5017367401527,0,2,9,-475305456489,5,-26426894211,15,4,1,5175802553690,0,3,13,-633740608652,11,-1273186841832,7,-35235858948,19,3] ++ [1,2203032556688,0,1,3,8416577640306,23,4,1,2361467708851,0,2,19,-633740608652,7,11222103520408,27,4,1,2051979963130,0,2,19,604210374232,11,11222103520408,31,5,1,2370276673588,0,3,27,-1591483552290,23,-44044823685,15,14027629400510,39,4,1,2809805098497,0,1,7,9428753961824,47,5])) ++ ([1,2818614063234,0,2,39,-44044823685,15,11785942452280,55,5,1,4279218395,0,2,39,14027629400510,23,11785942452280,63,6,1,13088183132,0,3,55,-52853788422,47,16833155280612,31,14143130942736,77,4,1,9930892530814,0,1,13,-19654100517148,79,5,1,10089327682977,0,2,77,-792175760815,15,-24567625646435] ++ ([95,6,1,7283801802875,0,2,79,16833155280612,31,-29481150775722,111,6,1,7732139192521,0,2,79,14143130942736,47,-29481150775722,127,7,1,4926613312419,0,3,111,19638681160714,95,16500319433192,63,-34394675905009,205,5,1,5004279218395,0,1,77,24633066562095,207,6,1,5162714370558,0,2,205,-950610912978] ++ [79,29559679874514,223,7,1,2357188490456,0,2,207,19638681160714,95,34486293186933,239,7,1,2805525880102,0,2,207,16500319433192,111,34486293186933,255,8,1,0,0,3,239,22444207040816,223,18857507923648,127,39412906499352])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255],28,255,-37989276812110,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4936598155341,0,24388809320825,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,5009984842922,0,24537009102119,[(0, -73386687581)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] [⟨2,4935171749209,0,24387382914693,[(0, 1426406132)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,5008558436790,0,24534156289855,[(2, -146773375162),(1, 2852812264)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5008558436790,0,27498117322120,[(1, 2852812264)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5166993588953,0,27973422778609,[(5, -475305456489),(3, -475305456489)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4858932249364,0,28796260723593,[(1, 302105187116)],[9,11,13,15,27,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4857505843232,0,28791981505197,[(9, 4279218396),(3, 453157780674)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5017367401527,0,32555250328937,[(9, -475305456489),(5, -26426894211)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5175802553690,0,33188990937589,[(13, -633740608652),(11, -1273186841832),(7, -35235858948)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,2203032556688,0,16117578649549,[(3, 8416577640306)],[19,23,27,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2361467708851,0,16751319258201,[(19, -633740608652),(7, 11222103520408)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2051979963130,0,17569877984789,[(19, 604210374232),(11, 11222103520408)],[27,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2370276673588,0,19161361537079,[(27, -1591483552290),(23, -44044823685),(15, 14027629400510)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2809805098497,0,18993006206431,[(7, 9428753961824)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,2818614063234,0,21851385874955,[(39, -44044823685),(15, 11785942452280)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,4279218395,0,4965376805921,[(39, 14027629400510),(23, 11785942452280)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,13088183132,0,5018230594343,[(55, -52853788422),(47, 16833155280612),(31, 14143130942736)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨18,9930892530814,0,62178644733479,[(13, -19654100517148)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,10089327682977,0,68055868958876,[(77, -792175760815),(15, -24567625646435)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,7283801802875,0,53343801110581,[(79, 16833155280612),(31, -29481150775722)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7732139192521,0,56930500227749,[(79, 14143130942736),(47, -29481150775722)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4926613312419,0,39412906499352,[(111, 19638681160714),(95, 16500319433192),(63, -34394675905009)],[127,255]⟩])) (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨23,5004279218395,0,37545578171384,[(77, 24633066562095)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5162714370558,0,38496189084362,[(205, -950610912978),(79, 29559679874514)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2357188490456,0,18857507923648,[(207, 19638681160714),(95, 34486293186933)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2805525880102,0,22444207040816,[(207, 16500319433192),(111, 34486293186933)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 22444207040816),(223, 18857507923648),(127, 39412906499352)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(27, 159, 170846988448243),(26, 33, -584781994563944),(25, 40, -668077083008595),(24, 12, -396663661616937),(23, 2, -66364169260808),(22, 86, -3460763042216338),(21, 21, -1110334323070904),(20, 28, -1472693804554350),(19, 10, -623995069275313),(18, 2, -115630302384998),(17, 37, -479553154610121),(16, 8, -129023910546555),(15, 11, -303477904690009),(14, 3, -87393899639989),(13, 18, -486369574122161),(12, 5, -137530945879665),(11, 5, -142642611369496),(10, 2, -59361279187955),(9, 8, -310239410197205),(8, 2, -76322101350702),(7, 3, -113044398001398),(6, 1, -37760558312575),(5, 3, -115680161525461),(4, 1, -38059810687427),(3, 2, -76194434468567),(2, 1, -37987850405978),(1, 1, -38062663499691),(0, 1, -37989276812110)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[]⟩]
def batchB001 : List Choice := [⟨2,79,[]⟩]
def batchB002 : List Choice := [⟨3,63,[]⟩]
def batchB003 : List Choice := [⟨5,48,[]⟩,⟨7,34,[]⟩]
def batchB005 : List Choice := [⟨9,13,[]⟩,⟨11,11,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨19,37,[]⟩,⟨23,14,[]⟩]
def batchB011 : List Choice := [⟨27,8,[]⟩,⟨31,4,[]⟩,⟨39,14,[]⟩,⟨47,4,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB011)))⟩
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB011)))
end NOTTKernel.R00658

namespace NOTTKernel.R00658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,13,77],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00658
