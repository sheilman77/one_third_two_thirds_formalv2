import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006240603468,[],[[386078080861000000,0,2,3],[554803062278400000,0,3,4],[1991915051900000,4,5,6],[28563470904400000000,25,6,20,157],[8915147810000000,1,0],[8915147810000000,1,1],[8915147810000000,1,2],[8915147810000000,1,3],[8915147810000000,1,4],[8915147810000000,1,5],[8915147810000000,1,6]]⟩
def wire : List Int := (([7,4,-7649888393600,30,0,0,0,577510021553,0,0,1,1,1,576618506772,0,1,0,891514781,2,1,1,576618506772,0,1,0,891514781,3,2,1,577177106149,0,2,2,-1117198754,1,-1117198754,5,2,1,575726991991,0,1,1,1783029562,7,3,1,576285591368] ++ ([0,2,5,-1675798131,3,2674544343,9,2,1,575726991991,0,1,1,3862563838172,11,3,1,576285591368,0,2,9,-1675798131,3,3863455352953,13,3,1,574835477210,0,2,9,2674544343,5,2674544343,15,4,1,575394076587,0,3,13,-2234397508,11,3566059124,7,3566059124,19,3] ++ [1,577735705526,0,1,3,5546354824653,23,4,1,576844190745,0,2,19,3566059124,7,5545796225276,27,4,1,576844190745,0,2,19,3864346867734,11,-2234397508,31,5,1,575952675964,0,3,27,4457573905,23,4457573905,15,-2792996885,35,3,1,554916326692,0,1,3,66782338371,39,4])) ++ (([1,554024811911,0,2,35,3566059124,7,89043117828,43,4,1,554024811911,0,2,35,3864346867734,11,89043117828,47,5,1,553133297130,0,3,43,4457573905,39,4457573905,15,111303897285,51,4,1,555474926069,0,2,35,5545796225276,19,89043117828,55,5,1,554583411288,0,3,51,4457573905] ++ [39,5545237625899,23,111303897285,59,5,1,554583411288,0,3,51,3865238382515,43,-2792996885,27,111303897285,63,6,1,553691896507,0,4,59,5349088686,55,5349088686,47,-3351596262,31,133564676742,83,4,1,24043809019,0,1,19,2214767586028,87,5,1,23152294238,0,2,83,4457573905,23,2768459482535]) ++ ([91,5,1,23152294238,0,2,83,3865238382515,27,2768459482535,95,6,1,22260779457,0,3,91,5349088686,87,5349088686,31,3322151379042,115,5,1,1783029562,0,2,83,111303897285,51,2768459482535,119,6,1,891514781,0,3,115,5349088686,87,133564676742,55,3322151379042,123,6,1,891514781] ++ [0,3,115,3866129897296,91,133564676742,59,3322151379042,127,7,1,0,0,4,123,6240603467,119,6240603467,95,155825456199,63,3875843275549])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127],30,127,-7649888393600,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,577510021553,0,3478298529534,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,576618506772,0,3477407014753,[(0, 891514781)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,576618506772,0,3480307243069,[(0, 891514781)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,577177106149,0,3481424441823,[(2, -1117198754),(1, -1117198754)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,575726991991,0,3475623985191,[(1, 1783029562)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,576285591368,0,3478749897480,[(5, -1675798131),(3, 2674544343)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,575726991991,0,2904354567105,[(1, 3862563838172)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,576285591368,0,2906030365236,[(9, -1675798131),(3, 3863455352953)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,574835477210,0,3472949440848,[(9, 2674544343),(5, 2674544343)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,575394076587,0,3475183838356,[(13, -2234397508),(11, 3566059124),(7, 3566059124)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,577735705526,0,2337661175466,[(3, 5546354824653)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,576844190745,0,2908264762744,[(19, 3566059124),(7, 5545796225276)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,576844190745,0,2908264762744,[(19, 3864346867734),(11, -2234397508)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,575952675964,0,3477976835241,[(27, 4457573905),(23, 4457573905),(15, -2792996885)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,554916326692,0,3880515312316,[(3, 66782338371)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,554024811911,0,3876949253192,[(35, 3566059124),(7, 89043117828)],[39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,554024811911,0,3325598985624,[(35, 3864346867734),(11, 89043117828)],[43,47,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,553133297130,0,3872491679287,[(43, 4457573905),(39, 4457573905),(15, 111303897285)],[47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,555474926069,0,2780049174688,[(35, 5545796225276),(19, 89043117828)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,554583411288,0,3328391982509,[(51, 4457573905),(39, 5545237625899),(23, 111303897285)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,554583411288,0,3328391982509,[(51, 3865238382515),(43, -2792996885),(27, 111303897285)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,553691896507,0,3875843275549,[(59, 5349088686),(55, 5349088686),(47, -3351596262),(31, 133564676742)],[63,127]⟩]) (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨22,24043809019,0,122893589438,[(19, 2214767586028)],[83,87,91,95,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,23152294238,0,139805280209,[(83, 4457573905),(23, 2768459482535)],[87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,23152294238,0,139805280209,[(83, 3865238382515),(27, 2768459482535)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,22260779457,0,155825456199,[(91, 5349088686),(87, 5349088686),(31, 3322151379042)],[95,127]⟩] (List.replicate 19 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1783029562,0,11589692153,[(83, 111303897285),(51, 2768459482535)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,891514781,0,6240603467,[(115, 5349088686),(87, 133564676742),(55, 3322151379042)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,891514781,0,6240603467,[(115, 3866129897296),(91, 133564676742),(59, 3322151379042)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 6240603467),(119, 6240603467),(95, 155825456199),(63, 3875843275549)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(29, 150, 153219792304542),(28, 27, 69523430919095),(27, 27, 26310685937249),(26, 6, 3413959092890),(25, 32, 13339857302544),(24, 7, 13947836593007),(23, 7, 3566462801089),(22, 2, 222016666216),(21, 64, -209331558675068),(20, 14, -18480216194360),(19, 14, -28146902532628),(18, 4, -8104503298036),(17, 18, -101149995724016),(16, 5, -18532266677470),(15, 5, -37836170720520),(14, 2, -15166663478404),(13, 18, -64048054155912),(12, 5, -7846954250914),(11, 5, -10506766425612),(10, 2, -4207518505840),(9, 8, -45716565243356),(8, 2, -11428297801218),(7, 3, -11361426288018),(6, 1, -3786433040647),(5, 3, -22943768713848),(4, 1, -7647213849257),(3, 2, -15300228155146),(2, 1, -7648996878819),(1, 1, -7648996878819),(0, 1, -7649888393600)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,54,[]⟩,⟨2,34,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,29,[13,22]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,11,[1,6]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]
def batchB011 : List Choice := [⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB011))⟩
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB011))
end NOTTKernel.R00603

namespace NOTTKernel.R00603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00603
