import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[383319368549000000000,5,1,3],[70070937219500000,4,4,5],[44579856296280000,7,5,6],[22414928148140000000,1,7],[2228992814814000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-19691688969402,27,0,0,0,2712312183360,0,0,1,1,0,2699812183360,0,1,0,12500000000,2,1,0,1933173446262,0,1,0,779138737098,3,2,1,1920673446262,0,2,2,25000000000,1,1558277474196,5,2,1,6075348968715,0,1,1,-6751073570710,7,3,1,5296210231617] ++ ([0,2,5,2337416211294,3,-10126610356065,11,3,1,2291492814811,0,1,3,-1112458105647,15,4,1,5718041242462,0,2,11,-13706193710604,7,-1687324043380,21,3,1,5311127954225,0,1,5,2292663043470,23,4,1,4531989217127,0,2,21,3116554948392,7,3056884057960,31,5,1,4953820227972,0,2] ++ [23,-2109155054225,15,3821105072450,47,5,1,789221014490,0,1,15,24644101139860,63,6,1,25000000000,0,2,47,4585326086940,31,29572921367832,69,3,1,6062848968715,0,1,5,37500000000,71,4,1,5283710231617,0,2,69,3116554948392,7,50000000000,79,5,1,5705541242462,0,2,71,-2109155054225])) ++ ([15,62500000000,85,4,1,5298627954225,0,2,69,3056884057960,21,50000000000,87,5,1,4519489217127,0,3,85,3895693685490,71,3821105072450,23,62500000000,95,6,1,4941320227972,0,3,87,-2530986065070,79,4585326086940,31,75000000000,111,6,1,776721014490,0,2,79,29572921367832,47,75000000000,127,7] ++ ([1,12500000000,0,3,111,5349547101430,95,34501741595804,63,87500000000,199,5,1,5271210231617,0,1,71,62500000000,207,6,1,5693041242462,0,2,199,-2530986065070,79,75000000000,215,6,1,4506989217127,0,2,199,4585326086940,87,75000000000,223,7,1,4928820227972,0,3,215,-2952817075915,207,5349547101430] ++ [95,87500000000,239,7,1,764221014490,0,2,207,34501741595804,111,87500000000,255,8,1,0,0,3,239,6113768115920,223,39430561823776,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255],27,255,-19691688969402,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2712312183360,0,15402414147647,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2699812183360,0,16156552884745,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] [⟨2,1933173446262,0,14623275410549,[(0, 779138737098)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,1920673446262,0,14598275410549,[(2, 25000000000),(1, 1558277474196)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6075348968715,0,30067019394714,[(1, -6751073570710)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5296210231617,0,27729603183420,[(5, 2337416211294),(3, -10126610356065)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2291492814811,0,15710733516196,[(3, -1112458105647)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5718041242462,0,29416927226800,[(11, -13706193710604),(7, -1687324043380)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5311127954225,0,30767821261999,[(5, 2292663043470)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4531989217127,0,27651266313607,[(21, 3116554948392),(7, 3056884057960)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4953820227972,0,29760421367832,[(23, -2109155054225),(15, 3821105072450)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,789221014490,0,4772826086940,[(15, 24644101139860)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,25000000000,0,187500000000,[(47, 4585326086940),(31, 29572921367832)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,6062848968715,0,36029868363429,[(5, 37500000000)],[69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5283710231617,0,32913313415037,[(69, 3116554948392),(7, 50000000000)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5705541242462,0,35022468469262,[(71, -2109155054225),(15, 62500000000)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,5298627954225,0,35966449216224,[(69, 3056884057960),(21, 50000000000)],[85,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4519489217127,0,32070755530734,[(85, 3895693685490),(71, 3821105072450),(23, 62500000000)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4941320227972,0,34601741595804,[(87, -2530986065070),(79, 4585326086940),(31, 75000000000)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,776721014490,0,5449547101430,[(79, 29572921367832),(47, 75000000000)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,12500000000,0,100000000000,[(111, 5349547101430),(95, 34501741595804),(63, 87500000000)],[127,255]⟩] (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨21,5271210231617,0,38084523646654,[(71, 62500000000)],[199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5693041242462,0,40615509711724,[(199, -2530986065070),(79, 75000000000)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4506989217127,0,36477744747861,[(199, 4585326086940),(87, 75000000000)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4928820227972,0,39430561823776,[(215, -2952817075915),(207, 5349547101430),(95, 87500000000)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,764221014490,0,6113768115920,[(207, 34501741595804),(111, 87500000000)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 6113768115920),(223, 39430561823776),(127, 100000000000)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(26, 138, 1349162390994252),(25, 27, 41423246204796),(24, 55, -1362030548814840),(23, 14, -306922759833438),(22, 13, -379346803456146),(21, 4, -104230736360178),(20, 56, 330417054166776),(19, 14, -28977591084510),(18, 28, -706415658781036),(17, 10, -221783327821020),(16, 2, -47423477978794),(15, 9, -265667122835688),(14, 4, -104480736360178),(13, 1, -26392762540112),(12, 14, 23642879929790),(11, 5, -29841760559310),(10, 9, -235598282256088),(9, 4, -93204921142828),(8, 1, -24137599496642),(7, 5, -153062266258610),(6, 2, -39233377938804),(5, 3, -81354528768458),(4, 1, -26430262540112),(3, 2, -37008461727510),(2, 1, -18912550232304),(1, 1, -19679188969402),(0, 1, -19691688969402)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09128

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09128

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09128

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09128

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09128

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09128

namespace NOTTKernel.R09128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09128
