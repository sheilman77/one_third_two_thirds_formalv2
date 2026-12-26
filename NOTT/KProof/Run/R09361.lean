import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046738614771,[],[[172427638152500000,4,6,7],[2468273314580000000000,5,7,8],[3339176989315000,28,5,7,5],[24682733145800000000,32,8,100,997,9970,5],[51931794190000000,1,0],[51931794190000000,1,1],[51931794190000000,1,2],[51931794190000000,1,3],[51931794190000000,1,4],[51931794190000000,1,5],[51931794190000000,1,6],[51931794190000000,1,7],[51931794190000000,1,8]]⟩
def wire : List Int := (([9,7,-19678730541959,25,0,0,0,2515011929349,0,0,1,1,0,2509818749930,0,1,0,5193179419,2,1,0,2509818749930,0,1,0,5193179419,3,2,1,2504625570511,0,2,2,10386358838,1,10386358838,5,2,1,2504625570511,0,1,1,10386358838,7,3,1,2499432391092] ++ [0,2,5,15579538257,3,15579538257,11,3,1,2499432391092,0,1,3,15579538257,15,4,1,5088039846829,0,2,11,-10354429822948,7,-10354429822948,21,3,1,2624959711668,0,1,5,-361002423471,23,4,1,2619766532249,0,2,21,20772717676,7,-481336564628,31,5,1,5208373987986,0,2]) ++ ([23,-12943037278685,15,-601670705785,47,5,1,1743669678095,0,1,15,16721850843670,63,6,1,1864003819252,0,2,47,-722004846942,31,20066221012404,85,4,1,769962830149,0,1,21,7419987526076,87,5,1,764769650730,0,2,85,25965897095,23,9274984407595,95,6,1,3353377106467,0,2,87,-15531644734422] ++ ([31,11129981289114,127,7,1,9006937733,0,2,95,23410591181138,63,12984978170633,143,5,1,5084226088515,0,1,15,19068791570,159,6,1,5204560229672,0,2,143,-722004846942,31,22882549884,175,6,1,1739855919781,0,2,143,20066221012404,47,22882549884,191,7,1,1860190060938,0,3,175,-842338988099] ++ [159,23410591181138,63,26696308198,223,7,1,3349563348153,0,2,159,12984978170633,95,26696308198,255,8,1,5193179419,0,3,223,26754961349872,191,14839975052152,127,30510066512,479,8,1,3344370168734,0,1,223,41545435352,511,9,1,0,0,2,479,30099331518606,255,46738614771])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,479,511],25,511,-19678730541959,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2515011929349,0,15056725665956,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,479,511]⟩] [⟨1,2509818749930,0,15051532486537,[(0, 5193179419)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,2509818749930,0,16775808868061,[(0, 5193179419)],[2,3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,2504625570511,0,16765422509223,[(2, 10386358838),(1, 10386358838)],[3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2504625570511,0,15041146127699,[(1, 10386358838)],[5,7,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2499432391092,0,16749842970966,[(5, 15579538257),(3, 15579538257)],[7,15,23,31,47,63,87,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2499432391092,0,18707643025696,[(3, 15579538257)],[11,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5088039846829,0,29062072848644,[(11, -10354429822948),(7, -10354429822948)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2624959711668,0,15402148551170,[(5, -361002423471)],[21,23,31,63,85,87,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2619766532249,0,17231179535594,[(21, 20772717676),(7, -481336564628)],[23,31,63,87,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5208373987986,0,33128447864320,[(23, -12943037278685),(15, -601670705785)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1743669678095,0,12340222004974,[(15, 16721850843670)],[47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1864003819252,0,13062226851916,[(47, -722004846942),(31, 20066221012404)],[63,127,191,255,511]⟩] (List.replicate 21 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,769962830149,0,7982161025094,[(21, 7419987526076)],[85,87,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,764769650730,0,7956195127999,[(85, 25965897095),(23, 9274984407595)],[87,95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3353377106467,0,23487839862421,[(87, -15531644734422),(31, 11129981289114)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,9006937733,0,77248681283,[(95, 23410591181138),(63, 12984978170633)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,5084226088515,0,34110595691228,[(15, 19068791570)],[143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5204560229672,0,38297304848061,[(143, -722004846942),(31, 22882549884)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1739855919781,0,14044374678824,[(143, 20066221012404),(47, 22882549884)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1860190060938,0,14886713666923,[(175, -842338988099),(159, 23410591181138),(63, 26696308198)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3349563348153,0,26801699964643,[(159, 12984978170633),(95, 26696308198)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5193179419,0,46738614771,[(223, 26754961349872),(191, 14839975052152),(127, 30510066512)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨23,3344370168734,0,30099331518606,[(223, 41545435352)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 30099331518606),(255, 46738614771)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(24, 122, 619642835729293),(23, 28, -573710015890493),(22, 94, 346178139310344),(21, 28, -574873288080349),(20, 38, -409266020813826),(19, 10, -115869896896290),(18, 14, -438499357655215),(17, 5, -149914662484115),(16, 28, 16405196563991),(15, 14, -318537373128768),(14, 5, -55868367173338),(13, 1, -12604165901097),(12, 14, -174595401232035),(11, 5, -66400752223615),(10, 9, -285180613885346),(9, 4, -80390104799716),(8, 1, -20024153427173),(7, 5, -150010006441965),(6, 2, -39295142930890),(5, 3, -58942714396335),(4, 1, -19663151003702),(3, 2, -39326302007404),(2, 1, -19673537362540),(1, 1, -19673537362540),(0, 1, -19678730541959)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09361

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09361

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09361

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09361

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09361

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09361

namespace NOTTKernel.R09361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09361
