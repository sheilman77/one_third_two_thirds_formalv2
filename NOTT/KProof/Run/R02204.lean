import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,51],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048069146805,[],[[42528225858700000,4,3,4],[41471100619080000,7,4,5],[20804220519260000000,1,6],[2073555030954000000000,5,5,6],[1280497617598000,13,2,4,5],[68670209720000000,1,0],[68670209720000000,1,1],[68670209720000000,1,2],[68670209720000000,1,3],[68670209720000000,1,4],[68670209720000000,1,5]]⟩
def wire : List Int := (([7,2,-14298201659230,27,0,0,0,2121624177755,0,0,1,1,0,2145717705209,0,1,0,-24093527454,2,1,1,5219076393625,0,1,0,-3097452215870,3,2,1,5274130469505,0,2,2,-110108151760,1,-6256825528592,5,2,1,858353066639,0,1,1,2574729277140,7,3,1,3986765830935] ++ ([0,2,5,-9385238292888,3,3862093915710,9,2,1,1682607877225,0,1,1,926219655968,11,3,1,4811020641521,0,2,9,-9385238292888,3,1389329483952,13,3,1,395243238655,0,2,9,3862093915710,5,1389329483952,15,4,1,3523656002951,0,3,13,-12513651057184,11,5149458554280,7,1852439311936,19,3] ++ [1,1764208508498,0,1,3,10529765883021,23,4,1,476843869928,0,2,19,5149458554280,7,14039687844028,27,4,1,1301098680514,0,2,19,1852439311936,11,14039687844028,31,5,1,13734041944,0,3,27,6436823192850,23,2315549139920,15,17549609805035,34,2,1,5212209372653,0,1,2,13734041944,35,3])) ++ ([1,5267263448533,0,2,34,-165162227640,3,20601062916,39,4,1,3979898809963,0,2,35,5149458554280,7,27468083888,43,4,1,4804153620549,0,2,35,1852439311936,11,27468083888,47,5,1,3516788981979,0,3,43,6436823192850,39,2315549139920,15,34335104860,51,4,1,1757341487526,0,2,35,14039687844028] ++ ([19,27468083888,55,5,1,469976848956,0,3,51,6436823192850,39,17549609805035,23,34335104860,59,5,1,1294231659542,0,3,51,2315549139920,43,17549609805035,27,34335104860,63,6,1,6867020972,0,4,59,7724187831420,55,2778658967904,47,21059531766042,31,41202125832,115,5,1,1750474466554,0,1,51,34335104860] ++ [119,6,1,463109827984,0,2,115,7724187831420,55,41202125832,123,6,1,1287364638570,0,2,115,2778658967904,59,41202125832,127,7,1,0,0,3,123,9011552469990,119,3241768795888,63,48069146804])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123,127],27,127,-14298201659230,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2121624177755,0,9065195254125,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2145717705209,0,9089288781579,[(0, -24093527454)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5219076393625,0,17973936698097,[(0, -3097452215870)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5274130469505,0,18084044849857,[(2, -110108151760),(1, -6256825528592)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,858353066639,0,6514559504439,[(1, 2574729277140)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3986765830935,0,16444508256584,[(5, -9385238292888),(3, 3862093915710)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1682607877225,0,8987323936197,[(1, 926219655968)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4811020641521,0,20565782309514,[(9, -9385238292888),(3, 1389329483952)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,395243238655,0,5125230020487,[(9, 3862093915710),(5, 1389329483952)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3523656002951,0,17638881077671,[(13, -12513651057184),(11, 5149458554280),(7, 1852439311936)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1764208508498,0,7554278966836,[(3, 10529765883021)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,476843869928,0,2404820412556,[(19, 5149458554280),(7, 14039687844028)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1301098680514,0,6526094465486,[(19, 1852439311936),(11, 14039687844028)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,13734041944,0,89271272636,[(27, 6436823192850),(23, 2315549139920),(15, 17549609805035)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,5212209372653,0,23138076923946,[(2, 13734041944)],[34,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨15,5267263448533,0,23303239151586,[(34, -165162227640),(3, 20601062916)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3979898809963,0,20376337919743,[(35, 5149458554280),(7, 27468083888)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4804153620549,0,25321866783259,[(35, 1852439311936),(11, 27468083888)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3516788981979,0,21107600912846,[(43, 6436823192850),(39, 2315549139920),(15, 34335104860)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,1757341487526,0,9263551307558,[(35, 14039687844028),(19, 27468083888)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,469976848956,0,2826728114708,[(51, 6436823192850),(39, 17549609805035),(23, 34335104860)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1294231659542,0,7772256978224,[(51, 2315549139920),(43, 17549609805035),(27, 34335104860)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,6867020972,0,48069146804,[(59, 7724187831420),(55, 2778658967904),(47, 21059531766042),(31, 41202125832)],[63,127]⟩] (List.replicate 51 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1750474466554,0,10965956627308,[(51, 34335104860)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,463109827984,0,3241768795888,[(115, 7724187831420),(55, 41202125832)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,1287364638570,0,9011552469990,[(115, 2778658967904),(59, 41202125832)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 9011552469990),(119, 3241768795888),(63, 48069146804)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(26, 112, 466599140247984),(25, 21, -66440467980864),(24, 21, 8566719782462),(23, 5, -30270438429034),(22, 70, 263788301586668),(21, 16, -50722558404662),(20, 16, -443014958916),(19, 5, -30442113953334),(18, 20, -280298008395010),(17, 6, -108038578087464),(16, 6, -91553481875744),(15, 3, -55590762677100),(14, 1, -17381919833156),(13, 18, 5274060970256),(12, 5, -29288946417974),(11, 5, -16100869448598),(10, 2, -17025350976094),(9, 8, -133494863267302),(8, 2, -19892218040598),(7, 3, -58087537597836),(6, 1, -13396075530716),(5, 3, -51493499113148),(4, 1, -11747565909544),(3, 2, -38084882742136),(2, 1, -17395653875100),(1, 1, -14322295186684),(0, 1, -14298201659230)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02204

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02204

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02204

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02204

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02204

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02204

namespace NOTTKernel.R02204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,51],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02204
