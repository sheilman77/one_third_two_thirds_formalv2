import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007627593801,[],[[274719794785500000,0,3,4],[241294419191400000,4,3,4],[23697110263000000,4,5,6],[21899425656880000,7,6,7],[120647209595700000000,25,7,20,173],[9534492250000000,1,0],[9534492250000000,1,1],[9534492250000000,1,2],[9534492250000000,1,3],[9534492250000000,1,4],[9534492250000000,1,5],[9534492250000000,1,6],[9534492250000000,1,7]]⟩
def wire : List Int := (([8,1,-19617108464692,27,0,0,0,2420571785710,0,0,1,1,1,2419618336485,0,1,0,953449225,2,1,1,2419618336485,0,1,0,953449225,3,2,1,2594327224432,0,2,2,-349417775894,1,-349417775894,5,2,1,3138637449134,0,1,1,-1438038225298,7,3,1,3313346337081] ++ ([0,2,5,-524126663841,3,-2157057337947,11,3,1,4767246122,0,1,3,7768679934930,15,4,1,741037855043,0,2,11,-2945082435684,7,10289233928152,21,3,1,5374965854652,0,1,5,-3961787268699,23,4,1,5566926238871,0,2,21,-767841536876,7,-6267121659305,31,5,1,2994617756833,0,2] ++ [23,12861542410190,15,-11267899508950,47,5,1,485861806917,0,1,15,1275880240630,63,6,1,2739441708707,0,2,47,-13521479410740,31,1531056288756,87,5,1,3051439605615,0,1,23,12577433166280,95,6,1,479131123577,0,2,87,15433850892228,31,15092919799536,127,7,1,223955075451,0,2,95,1786232336882])) ++ ([63,17608406432792,133,3,1,2914682373683,0,1,5,671865226353,135,4,1,3089391261630,0,2,133,-698835551788,7,895820301804,143,5,1,517082779592,0,2,135,12861542410190,15,1119775377255,149,4,1,5151010779201,0,2,133,-6198115674217,21,895820301804,151,5,1,5342971163420,0,3,149,-959801921095] ++ ([135,-8520701561095,23,1119775377255,159,6,1,2770662681382,0,3,151,15433850892228,143,-13521479410740,31,1343730452706,175,6,1,261906731466,0,2,143,1531056288756,47,1343730452706,191,7,1,2515486633256,0,3,175,-15775059312530,159,1786232336882,63,1567685528157,215,6,1,2827484530164,0,2,151,15092919799536,87,1343730452706] ++ [223,7,1,255176048126,0,3,215,18006159374266,159,17608406432792,95,1567685528157,255,8,1,0,0,3,223,2041408385008,191,20123893066048,127,1791640603608])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255],27,255,-19617108464692,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2420571785710,0,11443577619431,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩] (HAppend.hAppend [⟨1,2419618336485,0,11442624170206,[(0, 953449225)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩] [⟨2,2419618336485,0,11442624170206,[(0, 953449225)],[2,3,7,11,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩])) (HAppend.hAppend [⟨3,2594327224432,0,11792041946100,[(2, -349417775894),(1, -349417775894)],[3,7,11,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3138637449134,0,16733551711165,[(1, -1438038225298)],[5,7,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3313346337081,0,17257678375006,[(5, -524126663841),(3, -2157057337947)],[7,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4767246122,0,4023362011170,[(3, 7768679934930)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,741037855043,0,6968444446854,[(11, -2945082435684),(7, 10289233928152)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5374965854652,0,30764493613340,[(5, -3961787268699)],[21,23,31,63,87,95,127,149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5566926238871,0,31532335150216,[(21, -767841536876),(7, -6267121659305)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2994617756833,0,18670792740026,[(23, 12861542410190),(15, -11267899508950)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,485861806917,0,5692564206224,[(15, 1275880240630)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2739441708707,0,19400047036400,[(47, -13521479410740),(31, 1531056288756)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,3051439605615,0,19011723832718,[(23, 12577433166280)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,479131123577,0,3577872940490,[(87, 15433850892228),(31, 15092919799536)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,223955075451,0,1791640603608,[(95, 1786232336882),(63, 17608406432792)],[127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,2914682373683,0,18042596900676,[(5, 671865226353)],[133,135,143,149,151,159,175,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3089391261630,0,18741432452464,[(133, -698835551788),(7, 895820301804)],[135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,517082779592,0,5879890042274,[(135, 12861542410190),(15, 1119775377255)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨19,5151010779201,0,34123863788933,[(133, -6198115674217),(21, 895820301804)],[149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5342971163420,0,35083665710028,[(149, -959801921095),(135, -8520701561095),(23, 1119775377255)],[151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2770662681382,0,19649814817800,[(151, 15433850892228),(143, -13521479410740),(31, 1343730452706)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,261906731466,0,4348833753518,[(143, 1531056288756),(47, 1343730452706)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2515486633256,0,20123893066048,[(175, -15775059312530),(159, 1786232336882),(63, 1567685528157)],[191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,2827484530164,0,20047567759274,[(151, 15092919799536),(87, 1343730452706)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,255176048126,0,2041408385008,[(215, 18006159374266),(159, 17608406432792),(95, 1567685528157)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 2041408385008),(191, 20123893066048),(127, 1791640603608)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223]⟩
def initial : Sparse.Cells := [(26, 138, 179792658764381),(25, 55, 36722185710572),(24, 14, -180644877201499),(23, 56, -1077958487475000),(22, 14, -130774334157483),(21, 28, -505065183499786),(20, 10, -276849962485326),(19, 2, -50700603896289),(18, 9, -92412065259971),(17, 4, -84217282824010),(16, 1, -20382328014412),(15, 27, -66560808642735),(14, 13, -43069276812084),(13, 4, -60099034522357),(12, 14, -293230242269205),(11, 5, -58860427759846),(10, 9, -180541924054463),(9, 4, -110408767187477),(8, 1, -25015980509464),(7, 5, -65239828962996),(6, 2, -24393785712862),(5, 3, -65823580163222),(4, 1, -21054193240765),(3, 2, -39931145582722),(2, 1, -19616155015467),(1, 1, -19616155015467),(0, 1, -19617108464692)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,85,[]⟩]
def batchB001 : List Choice := [⟨2,91,[]⟩]
def batchB002 : List Choice := [⟨3,70,[]⟩]
def batchB003 : List Choice := [⟨5,30,[]⟩,⟨7,25,[]⟩]
def batchB005 : List Choice := [⟨11,50,[43,44,45]⟩,⟨15,25,[20]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[5,6]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,2,[]⟩]
def batchB014 : List Choice := [⟨127,3,[1,2]⟩,⟨133,6,[]⟩,⟨135,8,[]⟩,⟨143,4,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB014)))⟩
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB014)))
end NOTTKernel.R07208

namespace NOTTKernel.R07208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07208
