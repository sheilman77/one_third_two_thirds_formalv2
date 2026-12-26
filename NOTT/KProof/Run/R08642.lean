import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,107],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30061714693104,[],[[88431970240400000,17],[323154456638850000,2,2,3],[25203506778000000,4,4,5],[103159583461170000,7,5,6],[67228385371950000000,1,7],[3600834145557000000000,5,6,7],[77143366380000000,1,0],[77143366380000000,1,1],[77143366380000000,1,2],[77143366380000000,1,3],[77143366380000000,1,4],[77143366380000000,1,5],[77143366380000000,1,6]]⟩
def wire : List Int := (([8,7,-21415797517797,23,0,0,0,3143266000288,0,0,1,1,0,3140694554742,0,1,0,2571445546,2,1,0,3140694554742,0,1,0,2571445546,3,2,1,3138123109196,0,2,2,5142891092,1,5142891092,5,2,1,105556413512,0,1,1,6070276282460,7,3,1,102984967966] ++ [0,2,5,7714336638,3,9105414423690,11,3,1,7350985956383,0,1,3,-12638588541561,15,4,1,4315847815153,0,2,11,12140552564920,7,-16851451388748,21,3,1,12857227728,0,1,5,278097557352,23,4,1,10285782182,0,2,21,10285782184,7,370796743136,31,5,1,4223148629369,0,2]) ++ ([23,-21064314235935,15,463495928920,43,4,1,3132980218105,0,1,11,16872022953112,47,5,1,97842076875,0,2,43,15175690706150,15,21090028691390,63,6,1,5142891091,0,2,47,556195114704,31,25308034429668,75,4,1,8386511195838,0,1,11,-4142100957820,79,5,1,5351373054608,0,2,75,15175690706150] ++ ([15,-5177626197275,95,6,1,5258673868824,0,2,79,556195114704,31,-6213151436730,107,5,1,4168505457560,0,2,75,21090028691390,43,-5177626197275,111,6,1,1133367316330,0,3,107,18210828847380,79,25308034429668,47,-6213151436730,127,7,1,1040668130546,0,3,111,648894300488,95,29526040167946,63,-7248676676185,235,6] ++ [1,3127837327014,0,1,107,6244008783276,239,7,1,92699185784,0,2,235,21245966988610,111,7284676913822,255,8,1,0,0,2,239,741593486272,127,8325345044368])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,235,239,255],23,255,-21415797517797,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3143266000288,0,11681619629458,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩] [⟨1,3140694554742,0,11679048183912,[(0, 2571445546)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩]) (HAppend.hAppend [⟨2,3140694554742,0,14801742619834,[(0, 2571445546)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend [⟨3,3138123109196,0,14796599728742,[(2, 5142891092),(1, 5142891092)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,105556413512,0,5608771901452,[(1, 6070276282460)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,102984967966,0,5691185305052,[(5, 7714336638),(3, 9105414423690)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7350985956383,0,33680577142149,[(3, -12638588541561)],[11,15,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4315847815153,0,22722892174277,[(11, 12140552564920),(7, -16851451388748)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,12857227728,0,5330674344100,[(5, 278097557352)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,10285782182,0,5320388561916,[(21, 10285782184),(7, 370796743136)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4223148629369,0,26384702797851,[(23, -21064314235935),(15, 463495928920)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,3132980218105,0,16808554189037,[(11, 16872022953112)],[43,47,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,97842076875,0,1632863482887,[(43, 15175690706150),(15, 21090028691390)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5142891091,0,1076668368183,[(47, 556195114704),(31, 25308034429668)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨14,8386511195838,0,47327127938864,[(11, -4142100957820)],[75,79,95,107,111,127,235,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5351373054608,0,33334304829762,[(75, 15175690706150),(15, -5177626197275)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5258673868824,0,37851385212314,[(79, 556195114704),(31, -6213151436730)],[95,127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4168505457560,0,26237099247474,[(75, 21090028691390),(43, -5177626197275)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,1133367316330,0,8026270400094,[(107, 18210828847380),(79, 25308034429668),(47, -6213151436730)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1040668130546,0,8325345044368,[(111, 648894300488),(95, 29526040167946),(63, -7248676676185)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 107 (default : Site)) (HAppend.hAppend [⟨20,3127837327014,0,21987560474882,[(107, 6244008783276)],[235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,92699185784,0,741593486272,[(235, 21245966988610),(111, 7284676913822)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 741593486272),(127, 8325345044368)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,235,239]⟩
def initial : Sparse.Cells := [(22, 72, 140245287824957),(21, 22, 50711109547303),(20, 4, -53926002778962),(19, 50, -343048130638730),(18, 18, -111470940076971),(17, 4, -78902037912066),(16, 16, -528376149450745),(15, 7, -206221460385090),(14, 2, -76377545361080),(13, 16, -71318954387974),(12, 7, -32854938119901),(11, 2, -34349297539216),(10, 9, -270129691938013),(9, 4, -53882749188938),(8, 1, -15064852232439),(7, 5, -134307165449935),(6, 2, -68093343445440),(5, 3, -39940572968091),(4, 1, -15342949789791),(3, 2, -42816166362318),(2, 1, -21413226072251),(1, 1, -21413226072251),(0, 1, -21415797517797)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,43,[]⟩,⟨7,16,[]⟩,⟨11,0,[]⟩,⟨15,6,[]⟩,⟨21,11,[]⟩]
def batchB006 : List Choice := [⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R08642

namespace NOTTKernel.R08642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,107],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08642
