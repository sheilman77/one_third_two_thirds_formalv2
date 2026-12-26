import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033798939337,[],[[160647096398100000,3,3,4,3],[41967645180100000,7,4,5],[22264775495600000000,1,7],[1974511835867000000000,5,5,7],[42248674170000000,1,0],[42248674170000000,1,1],[42248674170000000,1,2],[42248674170000000,1,3],[42248674170000000,1,4],[42248674170000000,1,5],[42248674170000000,1,6]]⟩
def wire : List Int := (([8,2,-18890777222533,27,0,0,0,2256051621477,0,0,1,1,0,2401228553711,0,1,0,-145176932234,2,1,1,5269444410879,0,1,0,-3013392789402,3,2,1,5414621343113,0,2,2,-290353864468,1,-6026785578804,5,2,1,2397003686294,0,1,1,8449734834,7,3,1,5410396475696] ++ ([0,2,5,-9040178368206,3,12674602251,9,2,1,641130922663,0,1,1,3520195262096,11,3,1,3654523712065,0,2,9,-9040178368206,3,5280292893144,13,3,1,636906055246,0,2,9,12674602251,5,5280292893144,15,4,1,3650298844648,0,3,13,-12053571157608,11,16899469668,7,7040390524192,23,4] ++ [1,1772772233299,0,1,7,14550496969588,31,5,1,12674602251,0,2,23,8800488155240,15,18188121211985,34,2,1,5512960389738,0,1,2,-487031957718,35,3,1,5658137321972,0,2,34,-435530796702,3,-730547936577,39,4,1,5653912454555,0,2,35,16899469668,7,-974063915436,43,4,1,3898039690924])) ++ ([0,2,35,7040390524192,11,-974063915436,47,5,1,3893814823507,0,3,43,21124337085,39,8800488155240,15,-1217579894295,55,5,1,2016288212158,0,2,39,18188121211985,23,-1217579894295,63,6,1,256190581110,0,3,55,10560585786288,47,21825745454382,31,-1461095873154,87,5,1,1768547365882,0,1,23,21124337085] ++ ([95,6,1,8449734834,0,2,87,10560585786288,31,25349204502,119,6,1,2012063344741,0,2,87,-1461095873154,55,25349204502,127,7,1,251965713693,0,3,119,12320683417336,95,-1704611852013,63,29574071919,171,5,1,3646073977231,0,1,43,1259828568465,175,6,1,3641849109814,0,2,171,25349204502] ++ [47,1511794282158,191,7,1,4224867417,0,2,175,25463369696779,63,1763759995851,255,8,1,0,0,2,191,33798939336,127,2015725709544])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,171,175,191,255],27,255,-18890777222533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2256051621477,0,9858706048523,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] (HAppend.hAppend [⟨1,2401228553711,0,10003882980757,[(0, -145176932234)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] [⟨2,5269444410879,0,23409768924644,[(0, -3013392789402)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩])) (HAppend.hAppend [⟨3,5414621343113,0,23700122789112,[(2, -290353864468),(1, -6026785578804)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2397003686294,0,11751306009554,[(1, 8449734834)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5410396475696,0,23687448186861,[(5, -9040178368206),(3, 12674602251)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,641130922663,0,6483687718661,[(1, 3520195262096)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3654523712065,0,18541483743686,[(9, -9040178368206),(3, 5280292893144)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,636906055246,0,6471013116410,[(9, 12674602251),(5, 5280292893144)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3650298844648,0,18524584274018,[(13, -12053571157608),(11, 16899469668),(7, 7040390524192)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1772772233299,0,9136951217273,[(7, 14550496969588)],[23,31,55,63,87,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,12674602251,0,336463062033,[(23, 8800488155240),(15, 18188121211985)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,5512960389738,0,30127634606426,[(2, -487031957718)],[34,35,39,43,47,55,63,119,127,171,175,191,255]⟩] (HAppend.hAppend [⟨13,5658137321972,0,30563165403128,[(34, -435530796702),(3, -730547936577)],[35,39,43,47,55,63,119,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5653912454555,0,30546265933460,[(35, 16899469668),(7, -974063915436)],[39,47,55,63,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3898039690924,0,23644428726654,[(35, 7040390524192),(11, -974063915436)],[43,47,63,127,171,175,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3893814823507,0,23623304389569,[(43, 21124337085),(39, 8800488155240),(15, -1217579894295)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2016288212158,0,12358144721475,[(39, 18188121211985),(23, -1217579894295)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,256190581110,0,1797558935187,[(55, 10560585786288),(47, 21825745454382),(31, -1461095873154)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,1768547365882,0,10871699643819,[(23, 21124337085)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,8449734834,0,311113857531,[(87, 10560585786288),(31, 25349204502)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2012063344741,0,14336409126880,[(87, -1461095873154),(55, 25349204502)],[119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,251965713693,0,2015725709544,[(119, 12320683417336),(95, -1704611852013),(63, 29574071919)],[127,255]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3646073977231,0,25522517840617,[(43, 1259828568465)],[171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,3641849109814,0,25497168636115,[(171, 25349204502),(47, 1511794282158)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4224867417,0,33798939336,[(175, 25463369696779),(63, 1763759995851)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 33798939336),(127, 2015725709544)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,171,175,191]⟩
def initial : Sparse.Cells := [(26, 132, 429299475069229),(25, 66, 287339299419320),(24, 26, -466515430144421),(23, 6, -107039756096988),(22, 66, 6691548823829),(21, 12, -111628179528756),(20, 14, -28103587217472),(19, 3, -31584733273592),(18, 40, 21256717613447),(17, 9, -75888301476220),(16, 20, -389863654917605),(15, 6, -114598727507778),(14, 6, -149716182780398),(13, 3, -71545092249483),(12, 1, -22391201969653),(11, 11, -28479452552266),(10, 3, -31648106284847),(9, 8, -168737780429019),(8, 2, -29250295817209),(7, 3, -61252615084563),(6, 1, -15515758892671),(5, 3, -75299597193611),(4, 1, -19027504419933),(3, 2, -47257263609974),(2, 1, -21904170011935),(1, 1, -19035954154767),(0, 1, -18890777222533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,23,[15]⟩,⟨11,6,[]⟩,⟨13,18,[10]⟩,⟨15,5,[]⟩,⟨23,9,[2]⟩]
def batchB009 : List Choice := [⟨31,19,[1,2,3,12,16]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,3,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R03956

namespace NOTTKernel.R03956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03956
