import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004377032685,[],[[788139160883100000,0,4,5],[23890637659000000,4,6,7],[8291916382440000,7,7,8],[10505103763350000000,32,8,100,997,9970,5],[4863369650000000,1,0],[4863369650000000,1,1],[4863369650000000,1,2],[4863369650000000,1,3],[4863369650000000,1,4],[4863369650000000,1,5],[4863369650000000,1,6],[4863369650000000,1,7],[4863369650000000,1,8]]⟩
def wire : List Int := (([9,7,-12762290885671,30,0,0,0,1054887409018,0,0,1,1,0,1054401072053,0,1,0,486336965,2,1,0,1054401072053,0,1,0,486336965,3,2,1,1053914735088,0,2,2,972673930,1,972673930,5,2,1,1053914735088,0,1,1,972673930,7,3,1,1053428398123] ++ ([0,2,5,1459010895,3,1459010895,11,3,1,1053428398123,0,1,3,1459010895,15,4,1,1070334445374,0,2,11,-67624189004,7,-67624189004,21,3,1,1053428398123,0,1,5,1459010895,23,4,1,1052942061158,0,2,21,1945347860,7,1945347860,31,5,1,1069848108409,0,2] ++ [23,-84530236255,15,2431684825,43,4,1,1052942061158,0,1,11,7883336956691,47,5,1,1293336074311,0,2,43,-1201970065765,15,6766383464146,63,6,1,1292849737346,0,2,47,2918021790,31,-1338009773622,79,5,1,813549347604,0,1,15,1283925488850,95,6,1,813063010639,0,2,79,2918021790])) ++ (([31,1540710586620,111,6,1,1036550976541,0,2,79,6543381835209,47,1540710586620,127,7,1,1036064639576,0,3,111,3404358755,95,-1561011402559,63,1797495684390,175,6,1,479076509791,0,1,47,4885557387120,191,7,1,478590172826,0,2,175,3404358755,63,5699816951640,239,7,1,222291412021,0,2] ++ [175,1797495684390,111,5699816951640,255,8,1,221805075056,0,3,239,3890695720,191,2054280782160,127,6514076516160,303,6,1,1071530999255,0,1,47,1330830450336,319,7,1,1071044662290,0,2,303,3404358755,63,1552635525392,367,7,1,814745901485,0,2,303,1797495684390,111,1552635525392,383,8,1,814259564520]) ++ ([0,3,367,3890695720,319,2054280782160,127,1774440600448,431,7,1,257271434735,0,2,303,5699816951640,175,1552635525392,447,8,1,256785097770,0,3,431,3890695720,319,6514076516160,191,1774440600448,495,8,1,486336965,0,3,431,2054280782160,367,6514076516160,239,1774440600448,511,9,1,0,0,4] ++ [495,4377032685,447,2311065879930,383,7328336080680,255,1996245675504])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511],30,511,-12762290885671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1054887409018,0,8171448132531,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend [⟨1,1054401072053,0,8170961795566,[(0, 486336965)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] [⟨2,1054401072053,0,8170961795566,[(0, 486336965)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1053914735088,0,8169989121636,[(2, 972673930),(1, 972673930)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1053914735088,0,8169989121636,[(1, 972673930)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1053428398123,0,8168530110741,[(5, 1459010895),(3, 1459010895)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1053428398123,0,8168530110741,[(3, 1459010895)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1070334445374,0,8236154299745,[(11, -67624189004),(7, -67624189004)],[15,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1053428398123,0,8329748747287,[(5, 1459010895)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1052942061158,0,8327803399427,[(21, 1945347860),(7, 1945347860)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1069848108409,0,8412333635682,[(23, -84530236255),(15, 2431684825)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,1052942061158,0,7259900638878,[(11, 7883336956691)],[43,47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1293336074311,0,8461870704643,[(43, -1201970065765),(15, 6766383464146)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1292849737346,0,9750343409304,[(47, 2918021790),(31, -1338009773622)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,813549347604,0,6952228810895,[(15, 1283925488850)],[79,95,111,127,239,255,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,813063010639,0,6949310789105,[(79, 2918021790),(31, 1540710586620)],[95,127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1036550976541,0,7478634584773,[(79, 6543381835209),(47, 1540710586620)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1036064639576,0,8510322191664,[(111, 3404358755),(95, -1561011402559),(63, 1797495684390)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,479076509791,0,3576313317523,[(47, 4885557387120)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,478590172826,0,4050526457664,[(175, 3404358755),(63, 5699816951640)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,222291412021,0,1778817633133,[(175, 1797495684390),(111, 5699816951640)],[239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,221805075056,0,1996245675504,[(239, 3890695720),(191, 2054280782160),(127, 6514076516160)],[255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,1071530999255,0,7758474766485,[(47, 1330830450336)],[303,319,367,383,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1071044662290,0,8825142396090,[(303, 3404358755),(63, 1552635525392)],[319,383,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,814745901485,0,6518453548845,[(303, 1797495684390),(111, 1552635525392)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,814259564520,0,7328336080680,[(367, 3890695720),(319, 2054280782160),(127, 1774440600448)],[383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,257271434735,0,2058657814845,[(303, 5699816951640),(175, 1552635525392)],[431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,256785097770,0,2311065879930,[(431, 3890695720),(319, 6514076516160),(191, 1774440600448)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,486336965,0,4377032685,[(431, 2054280782160),(367, 6514076516160),(239, 1774440600448)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(495, 4377032685),(447, 2311065879930),(383, 7328336080680),(255, 1996245675504)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(29, 280, 386906694833198),(28, 52, 153051294122034),(27, 60, -65205257515820),(26, 14, 9363722422206),(25, 84, -494023866648858),(24, 19, -58601725069214),(23, 23, -178248667368773),(22, 7, -33143266737253),(21, 84, -129071901139034),(20, 19, 16047540603250),(19, 23, -87010675991317),(18, 7, -8260178179765),(17, 42, -379022360638047),(16, 12, -56672554427395),(15, 14, -159325030281049),(14, 5, -57715357820175),(13, 16, -169971399549077),(12, 7, -42459079889605),(11, 2, -9752071814380),(10, 9, -115490657849404),(9, 4, -51029710064084),(8, 1, -12759372863881),(7, 5, -64134985264425),(6, 2, -25518745727762),(5, 3, -38278118591643),(4, 1, -12760831874776),(3, 2, -25521663749552),(2, 1, -12761804548706),(1, 1, -12761804548706),(0, 1, -12762290885671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,38,[]⟩,⟨5,39,[]⟩]
def batchB002 : List Choice := [⟨7,24,[]⟩,⟨11,16,[]⟩,⟨15,8,[]⟩,⟨21,36,[1,9,11,18,20,26,35]⟩]
def batchB006 : List Choice := [⟨23,26,[1,8,10,16,25]⟩,⟨31,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R08739

namespace NOTTKernel.R08739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08739
