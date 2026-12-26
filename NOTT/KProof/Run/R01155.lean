import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,255],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022904346915,[],[[500000000000000000,4,6,7],[250000000000000000000,26,8,20,177],[25449274350000000,1,0],[25449274350000000,1,1],[25449274350000000,1,2],[25449274350000000,1,3],[25449274350000000,1,4],[25449274350000000,1,5],[25449274350000000,1,6],[25449274350000000,1,7],[25449274350000000,1,8]]⟩
def wire : List Int := (([9,4,-42451171656403,25,0,0,0,5022904346915,0,0,1,1,1,5020359419480,0,1,0,2544927435,2,1,1,5020359419480,0,1,0,2544927435,3,2,1,5017814492045,0,2,2,5089854870,1,5089854870,5,2,1,5017814492045,0,1,1,5089854870,7,3,1,5015269564610] ++ [0,2,5,7634782305,3,7634782305,9,2,1,5017814492045,0,1,1,5089854870,11,3,1,5015269564610,0,2,9,7634782305,3,7634782305,13,3,1,5015269564610,0,2,9,7634782305,5,7634782305,15,4,1,5012724637175,0,3,13,10179709740,11,10179709740,7,10179709740,23,4]) ++ ([1,5376724637175,0,1,7,-1445820290260,31,5,1,5738179709740,0,2,23,-1807275362825,15,-3627275362825,39,4,1,5012724637175,0,1,7,10179709740,47,5,1,5010179709740,0,2,39,12724637175,15,12724637175,55,5,1,5374179709740,0,2,39,-1807275362825,23,12724637175,63,6,1,5735634782305] ++ ([0,3,55,-2168730435390,47,-4352730435390,31,15269564610,87,5,1,10179709740,0,1,23,26832724637175,95,6,1,371634782305,0,2,87,-2168730435390,31,32199269564610,119,6,1,7634782305,0,2,87,15269564610,55,32199269564610,127,7,1,369089854870,0,3,119,-2530185507955,95,17814492045,63,37565814492045] ++ [159,6,1,10371634782305,0,1,31,-27800730435390,191,7,1,10369089854870,0,2,159,17814492045,63,-32434185507955,223,7,1,5005089854870,0,2,159,37565814492045,95,-32434185507955,255,8,1,5002544927435,0,3,223,20359419480,191,42932359419480,127,-37067640580520,511,9,1,0,0,1,255,45022904346915])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511],25,511,-42451171656403,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5022904346915,0,30842521734575,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511]⟩] [⟨1,5020359419480,0,30839976807140,[(0, 2544927435)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5020359419480,0,30839976807140,[(0, 2544927435)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,5017814492045,0,30834886952270,[(2, 5089854870),(1, 5089854870)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5017814492045,0,30834886952270,[(1, 5089854870)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5015269564610,0,30827252169965,[(5, 7634782305),(3, 7634782305)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5017814492045,0,36562886952270,[(1, 5089854870)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5015269564610,0,36555252169965,[(9, 7634782305),(3, 7634782305)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5015269564610,0,36555252169965,[(9, 7634782305),(5, 7634782305)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5012724637175,0,36545072460225,[(13, 10179709740),(11, 10179709740),(7, 10179709740)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5376724637175,0,32273072460225,[(7, -1445820290260)],[23,31,55,63,87,95,119,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5738179709740,0,40172347823050,[(23, -1807275362825),(15, -3627275362825)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5012724637175,0,35817072460225,[(7, 10179709740)],[39,47,55,63,119,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5010179709740,0,41168347823050,[(39, 12724637175),(15, 12724637175)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5374179709740,0,37624347823050,[(39, -1807275362825),(23, 12724637175)],[55,63,119,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5735634782305,0,45521078258440,[(55, -2168730435390),(47, -4352730435390),(31, 15269564610)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,10179709740,0,5440347823050,[(23, 26832724637175)],[87,95,119,127,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,371634782305,0,7973078258440,[(87, -2168730435390),(31, 32199269564610)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,7634782305,0,5425078258440,[(87, 15269564610),(55, 32199269564610)],[119,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,369089854870,0,7955263766395,[(119, -2530185507955),(95, 17814492045),(63, 37565814492045)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,10371634782305,0,82609078258440,[(31, -27800730435390)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,10369089854870,0,87955263766395,[(159, 17814492045),(63, -32434185507955)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5005089854870,0,45043263766395,[(159, 37565814492045),(95, -32434185507955)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,5002544927435,0,45022904346915,[(223, 20359419480),(191, 42932359419480),(127, -37067640580520)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 45022904346915)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(24, 115, 285717258989780),(23, 115, -4891916740905445),(22, 25, -1061105842205575),(21, 39, -3016324633840697),(20, 11, -811299009982948),(19, 51, -598907598099373),(18, 9, -122211553622412),(17, 14, -208952194523752),(16, 3, -51146993234634),(15, 28, -1297064389047504),(14, 6, -264305986469268),(13, 11, -466542975193658),(12, 3, -127277167146159),(11, 11, -505490975193658),(10, 3, -131645167146159),(9, 8, -339405779056424),(8, 2, -84871804183586),(7, 3, -127307706275379),(6, 1, -42443536874098),(5, 3, -127307706275379),(4, 1, -42443536874098),(3, 2, -84887073748196),(2, 1, -42448626728968),(1, 1, -42448626728968),(0, 1, -42451171656403)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩]
def batchB002 : List Choice := [⟨3,45,[]⟩,⟨5,45,[]⟩]
def batchB004 : List Choice := [⟨7,37,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB009 : List Choice := [⟨23,30,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,0,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,20,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB009)))
end NOTTKernel.R01155

namespace NOTTKernel.R01155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,255],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01155
