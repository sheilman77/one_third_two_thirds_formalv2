import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068179376648,[],[[34572092738900000,4,4,5],[48271395363050000,7,5,6],[24220921902340000000,1,7],[2413569768153000000000,5,6,7],[85224220810000000,1,0],[85224220810000000,1,1],[85224220810000000,1,2],[85224220810000000,1,3],[85224220810000000,1,4],[85224220810000000,1,5],[85224220810000000,1,6]]⟩
def wire : List Int := (([8,7,-20242438616544,20,0,0,0,2481749144799,0,0,1,1,0,2473226722718,0,1,0,8522422081,2,1,0,2473226722718,0,1,0,8522422081,3,2,1,2464704300637,0,2,2,17044844162,1,17044844162,5,2,1,2464704300637,0,1,1,17044844162,7,3,1,6094705661972] ++ [0,2,5,-10890004084005,3,-10890004084005,15,4,1,6111351723405,0,1,7,-66584245732,23,4,1,5715293828989,0,1,7,1517647331932,31,5,1,5731939890422,0,2,23,-83230307165,15,1897059164915,47,5,1,396456677146,0,1,15,28574475231295,63,6,1,17044844163,0,2,47,2276470997898]) ++ ([31,34289370277554,71,4,1,6086183239890,0,1,7,34089688328,79,5,1,6102829301323,0,2,71,-83230307165,15,42612110410,87,5,1,5706771406907,0,2,71,1897059164915,23,42612110410,95,6,1,5723417468340,0,3,87,-99876368598,79,2276470997898,31,51134532492,111,6,1,387934255064,0,2] ++ [79,34289370277554,47,51134532492,127,7,1,8522422081,0,3,111,2655882830881,95,40004265323813,63,59656954574,215,6,1,5698248984826,0,1,87,51134532486,223,7,1,5714895046259,0,2,215,-116522430031,95,59656954567,255,8,1,0,0,2,223,45719160370072,127,68179376648]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255],20,255,-20242438616544,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2481749144799,0,20047761496921,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨1,2473226722718,0,20039239074840,[(0, 8522422081)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2473226722718,0,20039239074840,[(0, 8522422081)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨3,2464704300637,0,20022194230678,[(2, 17044844162),(1, 17044844162)],[3,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2464704300637,0,20022194230678,[(1, 17044844162)],[5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6094705661972,0,30912198314683,[(5, -10890004084005),(3, -10890004084005)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6111351723405,0,30978782560415,[(7, -66584245732)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5715293828989,0,34333976301611,[(7, 1517647331932)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5731939890422,0,34417206608776,[(23, -83230307165),(15, 1897059164915)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,396456677146,0,2404307329120,[(15, 28574475231295)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,17044844163,0,127836331222,[(47, 2276470997898),(31, 34289370277554)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6086183239890,0,36930202177918,[(7, 34089688328)],[71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,6102829301323,0,37013432485083,[(71, -83230307165),(15, 42612110410)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5706771406907,0,39972568331863,[(71, 1897059164915),(23, 42612110410)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5723417468340,0,40072444700461,[(87, -99876368598),(79, 2276470997898),(31, 51134532492)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,387934255064,0,2724062207529,[(79, 34289370277554),(47, 51134532492)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,8522422081,0,68179376648,[(111, 2655882830881),(95, 40004265323813),(63, 59656954574)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5698248984826,0,45602637940041,[(87, 51134532486)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5714895046259,0,45719160370072,[(215, -116522430031),(95, 59656954567)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 45719160370072),(127, 68179376648)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(19, 60, 654883955222445),(18, 24, -701993350312773),(17, 6, -175860220524165),(16, 36, 257162999094162),(15, 9, 11232081048258),(14, 18, -526507820390628),(13, 6, -176167027719081),(12, 6, -186860590868313),(11, 3, -93218357237934),(10, 9, 27922104538803),(9, 3, -7796953346229),(8, 6, -176846576773986),(7, 3, -88767684307122),(6, 3, -93520379040114),(5, 3, -93320626302918),(4, 1, -20216871350301),(3, 2, -40433742700602),(2, 1, -20233916194463),(1, 1, -20233916194463),(0, 1, -20242438616544)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10240

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10240

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10240

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10240

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10240

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10240

namespace NOTTKernel.R10240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10240
