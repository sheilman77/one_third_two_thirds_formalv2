import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,107],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061024561096,[],[[49836258138430000,7,4,5],[50240022562940000000,1,7],[76280701370000000,1,0],[76280701370000000,1,1],[76280701370000000,1,2],[76280701370000000,1,3],[76280701370000000,1,4],[76280701370000000,1,5],[76280701370000000,1,6]]⟩
def wire : List Int := (([8,2,-45650571380632,27,0,0,0,5077398747252,0,0,1,1,0,5069770677115,0,1,0,7628070137,2,1,1,5069770677115,0,1,0,7628070137,3,2,1,6300822803009,0,2,2,-2462104251788,1,-2462104251788,5,2,1,5062142606978,0,1,1,15256140274,7,3,1,6293194732872] ++ ([0,2,5,-3693156377682,3,22884210411,9,2,1,5062142606978,0,1,1,15256140274,11,3,1,6293194732872,0,2,9,-3693156377682,3,22884210411,13,3,1,5054514536841,0,2,9,22884210411,5,22884210411,15,4,1,6285566662735,0,3,13,-4924208503576,11,30512280548,7,30512280548,23,4] ++ [1,63260652862,0,1,7,24919736320040,31,5,1,55632582725,0,2,23,38140350685,15,31149670400050,35,3,1,11276820546715,0,1,3,-14927993231118,39,4,1,11269192476578,0,2,35,30512280548,7,-19903990974824,43,4,1,11269192476578,0,2,35,30512280548,11,-19903990974824,47,5,1,11261564406441])) ++ ([0,3,43,38140350685,39,38140350685,15,-24879988718530,55,5,1,5039258396568,0,2,39,31149670400050,23,-24879988718530,63,6,1,5031630326431,0,3,55,45768420822,47,37379604480060,31,-29855986462236,75,4,1,6285566662735,0,1,11,30512280548,79,5,1,6277938592598,0,2,75,38140350685,15,38140350685] ++ ([95,6,1,48004512588,0,2,79,37379604480060,31,45768420822,107,5,1,11261564406441,0,2,75,-24879988718530,43,38140350685,111,6,1,11253936336304,0,3,107,45768420822,79,-29855986462236,47,45768420822,127,7,1,5024002256294,0,3,111,43609538560070,95,-34831984205942,63,53396490959,235,6,1,6237562150147] ++ [0,1,107,30144013537764,239,7,1,6229934080010,0,2,235,53396490959,111,35168015794058,255,8,1,0,0,2,239,49839472640080,127,40192018050352])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255],27,255,-45650571380632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5077398747252,0,26693406768686,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend [⟨1,5069770677115,0,26685778698549,[(0, 7628070137)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] [⟨2,5069770677115,0,27924458894580,[(0, 7628070137)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend [⟨3,6300822803009,0,30386563146368,[(2, -2462104251788),(1, -2462104251788)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5062142606978,0,26670522558275,[(1, 15256140274)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6293194732872,0,30363678935957,[(5, -3693156377682),(3, 22884210411)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5062142606978,0,31654148372117,[(1, 15256140274)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6293194732872,0,36585984945830,[(9, -3693156377682),(3, 22884210411)],[11,15,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5054514536841,0,31631264161706,[(9, 22884210411),(5, 22884210411)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6285566662735,0,36555472665282,[(13, -4924208503576),(11, 30512280548),(7, 30512280548)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,63260652862,0,5443942615917,[(7, 24919736320040)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,55632582725,0,5405802265232,[(23, 38140350685),(15, 31149670400050)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,11276820546715,0,71471365642731,[(3, -14927993231118)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,11269192476578,0,71440853362183,[(35, 30512280548),(7, -19903990974824)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,11269192476578,0,77663159372056,[(35, 30512280548),(11, -19903990974824)],[43,47,63,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,11261564406441,0,77625019021371,[(43, 38140350685),(39, 38140350685),(15, -24879988718530)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5039258396568,0,40291182962133,[(39, 31149670400050),(23, -24879988718530)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5031630326431,0,40245414541311,[(55, 45768420822),(47, 37379604480060),(31, -29855986462236)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,6285566662735,0,42777778675155,[(11, 30512280548)],[75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6277938592598,0,42739638324470,[(75, 38140350685),(15, 38140350685)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,48004512588,0,5360033844410,[(79, 37379604480060),(31, 45768420822)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,11261564406441,0,80036882668803,[(75, -24879988718530),(43, 38140350685)],[107,111,127,235,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,11253936336304,0,83801556610422,[(107, 45768420822),(79, -29855986462236),(47, 45768420822)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5024002256294,0,40192018050352,[(111, 43609538560070),(95, -34831984205942),(63, 53396490959)],[127,255]⟩] (HAppend.hAppend (List.replicate 107 (default : Site)) [⟨24,6237562150147,0,49892869131039,[(107, 30144013537764)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,6229934080010,0,49839472640080,[(235, 53396490959),(111, 35168015794058)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 49839472640080),(127, 40192018050352)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239]⟩
def initial : Sparse.Cells := [(26, 141, 825584614815422),(25, 45, -1676247779252344),(24, 8, -309892989711881),(23, 96, -3599377607569626),(22, 37, -2667998545848281),(21, 8, -551045098013993),(20, 22, -338399744175394),(19, 11, -536819379299246),(18, 3, -145393633410003),(17, 37, -1442204261903300),(16, 8, -320819775648692),(15, 18, -1252908196391818),(14, 5, -331202200201825),(13, 5, -331202200201825),(12, 2, -126066081586802),(11, 11, -213259466785850),(10, 3, -70725961291527),(9, 8, -391845289746778),(8, 2, -91209605919620),(7, 3, -145485170251647),(6, 1, -45627687170221),(5, 3, -145485170251647),(4, 1, -45627687170221),(3, 2, -96210095124566),(2, 1, -45642943310495),(1, 1, -45642943310495),(0, 1, -45650571380632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,63,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,27,[]⟩,⟨11,8,[]⟩,⟨13,18,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R04300

namespace NOTTKernel.R04300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,107],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04300
