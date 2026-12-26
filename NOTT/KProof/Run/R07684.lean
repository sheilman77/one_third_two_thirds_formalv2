import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031171379351,[],[[190427225087800000,4,4,5],[29824371365250000,7,5,6],[24910655759010000,7,6,7],[131111251834750000000,25,7,20,173],[38964224190000000,1,0],[38964224190000000,1,1],[38964224190000000,1,2],[38964224190000000,1,3],[38964224190000000,1,4],[38964224190000000,1,5],[38964224190000000,1,6],[38964224190000000,1,7]]⟩
def wire : List Int := (([8,1,-19679600297897,30,0,0,0,2653396416044,0,0,1,1,1,2649499993625,0,1,0,3896422419,2,1,1,2649499993625,0,1,0,3896422419,3,2,1,2645603571206,0,2,2,7792844838,1,7792844838,5,2,1,3264757920097,0,1,1,-1230515852944,7,3,1,4140777267826] ++ ([0,2,5,-2628058043187,3,-4485521089860,15,4,1,4275511865271,0,1,7,-538938389780,23,4,1,2093977574666,0,1,7,8187198772640,31,5,1,2228712172111,0,2,23,-673672987225,15,10233998465800,47,5,1,2313534787058,0,1,15,9809885391065,63,6,1,266735093898,0,2,47,12280798158960] ++ [31,11771862469278,71,4,1,4009098057141,0,1,7,526716842740,79,5,1,4143832654586,0,2,71,-673672987225,15,658396053425,87,5,1,1962298363981,0,2,71,10233998465800,23,658396053425,95,6,1,2097032961426,0,3,87,-808407584670,79,12280798158960,31,790075264110,111,6,1,2181855576373,0,2])) ++ (([79,11771862469278,47,790075264110,127,7,1,135055883213,0,3,111,14327597852120,95,13733839547491,63,921754474795,133,3,1,3129702036884,0,1,5,405167649639,135,4,1,4005721384613,0,2,133,-3504077390916,7,540223532852,143,5,1,4140455982058,0,2,135,-673672987225,15,675279416065,151,5,1,1958921691453] ++ [0,2,135,10233998465800,23,675279416065,159,6,1,2093656288898,0,3,151,-808407584670,143,12280798158960,31,810335299278,175,6,1,2178478903845,0,2,143,11771862469278,47,810335299278,191,7,1,131679210685,0,3,175,14327597852120,159,13733839547491,63,945391182491,199,5,1,3874042173928,0,2,135,658396053425]) ++ ([71,675279416065,207,6,1,4008776771373,0,3,199,-808407584670,143,790075264110,79,810335299278,215,6,1,1827242480768,0,3,199,12280798158960,151,790075264110,87,810335299278,223,7,1,1961977078213,0,4,215,-943142182115,207,14327597852120,159,921754474795,95,945391182491,239,7,1,2046799693160,0,3,207,13733839547491] ++ [175,921754474795,111,945391182491,255,8,1,0,0,4,239,16374397545280,223,15695816625704,191,1053433685480,127,1080447065704])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,133,135,143,151,159,175,191,199,207,215,223,239,255],30,255,-19679600297897,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2653396416044,0,16810381300061,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2649499993625,0,16806484877642,[(0, 3896422419)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] [⟨2,2649499993625,0,16806484877642,[(0, 3896422419)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2645603571206,0,16798692032804,[(2, 7792844838),(1, 7792844838)],[3,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3264757920097,0,18656155079477,[(1, -1230515852944)],[5,7,15,23,31,47,63,71,79,87,95,111,127,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4140777267826,0,21284213122664,[(5, -2628058043187),(3, -4485521089860)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4275511865271,0,24004685803049,[(7, -538938389780)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2093977574666,0,13097014350024,[(7, 8187198772640)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2228712172111,0,13770687337249,[(23, -673672987225),(15, 10233998465800)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2313534787058,0,14279623026931,[(15, 9809885391065)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,266735093898,0,1998824867971,[(47, 12280798158960),(31, 11771862469278)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4009098057141,0,24239877494325,[(7, 526716842740)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4143832654586,0,27095084772155,[(71, -673672987225),(15, 658396053425)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1962298363981,0,14005879028525,[(71, 10233998465800),(23, 658396053425)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2097032961426,0,14814286613195,[(87, -808407584670),(79, 12280798158960),(31, 790075264110)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2181855576373,0,15408044917824,[(79, 11771862469278),(47, 790075264110)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,135055883213,0,1080447065704,[(111, 14327597852120),(95, 13733839547491),(63, 921754474795)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3129702036884,0,20708786723185,[(5, 405167649639)],[133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,4005721384613,0,24212864114101,[(133, -3504077390916),(7, 540223532852)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4140455982058,0,27068071391931,[(135, -673672987225),(15, 675279416065)],[143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1958921691453,0,13978865648301,[(135, 10233998465800),(23, 675279416065)],[151,159,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2093656288898,0,14787273232971,[(151, -808407584670),(143, 12280798158960),(31, 810335299278)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2178478903845,0,15381031537600,[(143, 11771862469278),(47, 810335299278)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,131679210685,0,1053433685480,[(175, 14327597852120),(159, 13733839547491),(63, 945391182491)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3874042173928,0,27033472602549,[(135, 658396053425),(71, 675279416065)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,4008776771373,0,30023414477824,[(199, -808407584670),(143, 790075264110),(79, 810335299278)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1827242480768,0,14752674443589,[(199, 12280798158960),(151, 790075264110),(87, 810335299278)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1961977078213,0,15695816625704,[(215, -943142182115),(207, 14327597852120),(159, 921754474795),(95, 945391182491)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2046799693160,0,16374397545280,[(207, 13733839547491),(175, 921754474795),(111, 945391182491)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 16374397545280),(223, 15695816625704),(191, 1053433685480),(127, 1080447065704)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,133,135,143,151,159,175,191,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(29, 192, 584330861233986),(28, 39, -417146168709327),(27, 78, -931838515003662),(26, 20, -246875712237537),(25, 20, -467210675588642),(24, 7, -159827169906246),(23, 39, -3480144494727),(22, 10, -127546669592380),(21, 20, -273783506858667),(20, 7, -98543314467046),(19, 7, -168352411766406),(18, 4, -94225600883752),(17, 1, -20501052078783),(16, 36, -6059519728194),(15, 9, -114791679868494),(14, 18, -247109864499654),(13, 6, -84863353621403),(12, 6, -143764779467738),(11, 3, -70260991484389),(10, 9, -28611258157119),(9, 3, -44028301008754),(8, 6, -92056526440913),(7, 3, -47279545694689),(6, 3, -73457957181949),(5, 3, -71841142012609),(4, 1, -20906219728422),(3, 2, -39335822061280),(2, 1, -19675703875478),(1, 1, -19675703875478),(0, 1, -19679600297897)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,2,[]⟩,⟨2,2,[]⟩,⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07684

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07684

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07684

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07684

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07684

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07684

namespace NOTTKernel.R07684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07684
