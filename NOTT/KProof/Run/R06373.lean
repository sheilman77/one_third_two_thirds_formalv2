import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062414797688,[],[[500000000000000000,4,5,6],[184000000000000000000,5,3,6],[4816000000000000000,27,8688],[78018497110000000,1,0],[78018497110000000,1,1],[78018497110000000,1,2],[78018497110000000,1,3],[78018497110000000,1,4],[78018497110000000,1,5],[78018497110000000,1,6],[78018497110000000,1,7]]⟩
def wire : List Int := (([8,6,-40262658724515,22,0,0,0,4878414797688,-28896000000000,0,1,1,0,5054612947977,-28896000000000,1,0,-176198150289,2,1,1,4870612947977,0,1,0,7801849711,3,2,1,5046811098266,0,2,2,-352396300578,1,15603699422,5,2,1,5046811098266,-28896000000000,1,1,15603699422,7,3,1,5039009248555] ++ [0,2,5,23405549133,3,23405549133,9,2,1,5042811098266,-28896000000000,1,1,23603699422,11,3,1,5035009248555,0,2,9,23405549133,3,35405549133,13,3,1,5035009248555,-28896000000000,2,9,23405549133,5,35405549133,15,4,1,5027207398844,0,3,13,31207398844,11,31207398844,7,47207398844,23,4]) ++ ([1,5395207398844,0,1,7,-1424792601156,31,5,1,5383405549133,0,2,23,59009248555,15,-1780990751445,55,5,1,23405549133,0,1,23,26859009248555,63,6,1,11603699422,0,2,55,70811098266,31,32230811098266,73,3,1,9855009248555,-28896000000000,1,9,-14436594450867,75,4,1,9847207398844,0,2] ++ ([73,31207398844,11,-19248792601156,77,4,1,9847207398844,-28896000000000,2,73,31207398844,13,-19248792601156,79,5,1,9839405549133,0,3,77,39009248555,75,39009248555,15,-24060990751445,95,6,1,10195603699422,0,2,79,-2137188901734,31,-28873188901734,127,7,1,4823801849711,0,2,95,37602612947977,63,-33685387052023,223,7] ++ [1,5371801849711,0,1,95,33766612947977,255,8,1,0,0,2,223,42974414797688,127,38590414797688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,223,255],22,255,-40262658724515,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4878414797688,-28896000000000,30088866589596,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,223,255]⟩] [⟨1,5054612947977,-28896000000000,30449064739885,[(0, -176198150289)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,4870612947977,0,30081064739885,[(0, 7801849711)],[2,3,7,11,15,23,31,55,63,75,79,95,127,223,255]⟩] (HAppend.hAppend [⟨3,5046811098266,0,30433461040463,[(2, -352396300578),(1, 15603699422)],[3,7,11,15,23,31,55,63,75,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5046811098266,-28896000000000,30433461040463,[(1, 15603699422)],[5,7,13,15,23,31,55,63,77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5039009248555,0,30410055491330,[(5, 23405549133),(3, 23405549133)],[7,15,23,31,55,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5042811098266,-28896000000000,35409461040463,[(1, 23603699422)],[9,11,13,15,31,63,73,75,77,79,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5035009248555,0,35386055491330,[(9, 23405549133),(3, 35405549133)],[11,15,31,63,75,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5035009248555,-28896000000000,35386055491330,[(9, 23405549133),(5, 35405549133)],[13,15,31,63,77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5027207398844,0,35354848092486,[(13, 31207398844),(11, 31207398844),(7, 47207398844)],[15,31,63,79,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5395207398844,0,31834848092486,[(7, -1424792601156)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5383405549133,0,37135838843931,[(23, 59009248555),(15, -1780990751445)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,23405549133,0,4975838843931,[(23, 26859009248555)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,11603699422,0,4905027745665,[(55, 70811098266),(31, 32230811098266)],[63,127,255]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9855009248555,-28896000000000,74126055491330,[(9, -14436594450867)],[73,75,77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,9847207398844,0,74094848092486,[(73, 31207398844),(11, -19248792601156)],[75,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,9847207398844,-28896000000000,74094848092486,[(73, 31207398844),(13, -19248792601156)],[77,79,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,9839405549133,0,74055838843931,[(77, 39009248555),(75, 39009248555),(15, -24060990751445)],[79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,10195603699422,0,76193027745665,[(79, -2137188901734),(31, -28873188901734)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4823801849711,0,38590414797688,[(95, 37602612947977),(63, -33685387052023)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,5371801849711,0,42974414797688,[(95, 33766612947977)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 42974414797688),(127, 38590414797688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,223]⟩
def initial : Sparse.Cells := [(21, 66, 419565719095346),(20, 26, -858125380247782),(19, 40, -1383260277304280),(18, 26, -1736057316895184),(17, 15, -923448464682750),(16, 3, -260785920682215),(15, 4, -233918560909620),(14, 1, -83747847626249),(13, 14, -153275478328176),(12, 3, -45080892936550),(11, 11, -462945940767350),(10, 3, -125657920682215),(9, 8, -323217121819240),(8, 2, -138571695252498),(7, 3, -121351542878747),(6, 1, -69311253175382),(5, 3, -121383542878747),(4, 1, -69319253175382),(3, 2, -81030506350764),(2, 1, -40254856874804),(1, 1, -69334856874804),(0, 1, -69158658724515)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,39,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,25,[]⟩,⟨11,4,[]⟩,⟨13,5,[]⟩,⟨15,3,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06373

namespace NOTTKernel.R06373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06373
