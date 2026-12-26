import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023208484856,[],[[226439414171000000,4,5,6],[2097961172294000000000,5,6,7],[2818822342998000,12,4,6],[140941117149900000000,25,7,20,173],[29010606070000000,1,0],[29010606070000000,1,1],[29010606070000000,1,2],[29010606070000000,1,3],[29010606070000000,1,4],[29010606070000000,1,5],[29010606070000000,1,6],[29010606070000000,1,7]]⟩
def wire : List Int := (([8,1,-19791627147246,20,0,0,0,2842030827852,0,0,1,1,1,2839129767245,0,1,0,2901060607,2,1,1,2839129767245,0,1,0,2901060607,3,2,1,2836228706638,0,2,2,5802121214,1,5802121214,5,2,1,2836228706638,0,1,1,5802121214,7,3,1,2833327646031] ++ [0,2,5,8703181821,3,8703181821,11,3,1,2998175539548,0,1,3,-485840498730,15,4,1,5258083544752,0,2,11,-9039632020816,7,-9699023594884,21,3,1,14505303033,0,1,5,8465170210815,23,4,1,11604242426,0,2,21,11604242428,7,11286893614420,31,5,1,2436360141147,0,2]) ++ ([23,-12123779493605,15,14108617018025,43,4,1,566032443715,0,1,11,9728572383332,47,5,1,2825940448919,0,2,43,-11299540026020,15,12160715479165,63,6,1,4217045314,0,2,47,16930340421630,31,14592858574998,79,5,1,5977628730749,0,1,15,-3597725929985,95,6,1,3155905327144,0,2,79,16930340421630] ++ [31,-4317271115982,111,6,1,3545485634916,0,2,79,14592858574998,47,-4317271115982,127,7,1,723762231311,0,3,111,19752063825235,95,17025001670831,63,-5036816301979,223,7,1,2432143095833,0,1,95,5066335619177,255,8,1,0,0,2,223,19457144766664,127,5790097850488]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,223,255],20,255,-19791627147246,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2842030827852,0,11707838264966,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,223,255]⟩] [⟨1,2839129767245,0,11704937204359,[(0, 2901060607)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2839129767245,0,14523759547357,[(0, 2901060607)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,223,255]⟩] [⟨3,2836228706638,0,14517957426143,[(2, 5802121214),(1, 5802121214)],[3,7,11,15,23,31,43,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2836228706638,0,11699135083145,[(1, 5802121214)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2833327646031,0,14509254244322,[(5, 8703181821),(3, 8703181821)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2998175539548,0,16112654327451,[(3, -485840498730)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5258083544752,0,29454757141532,[(11, -9039632020816),(7, -9699023594884)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,14505303033,0,3233964872330,[(5, 8465170210815)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,11604242426,0,3222360629902,[(21, 11604242428),(7, 11286893614420)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2436360141147,0,15346140123507,[(23, -12123779493605),(15, 14108617018025)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,566032443715,0,6384081944119,[(11, 9728572383332)],[43,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2825940448919,0,17683621970139,[(43, -11299540026020),(15, 12160715479165)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4217045314,0,753281548509,[(47, 16930340421630),(31, 14592858574998)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5977628730749,0,39745439942949,[(15, -3597725929985)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3155905327144,0,22815099521319,[(79, 16930340421630),(31, -4317271115982)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,3545485634916,0,25542161675723,[(79, 14592858574998),(47, -4317271115982)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,723762231311,0,5790097850488,[(111, 19752063825235),(95, 17025001670831),(63, -5036816301979)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,2432143095833,0,19457144766664,[(95, 5066335619177)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 19457144766664),(127, 5790097850488)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 56, 125312229762360),(18, 14, -210056885031976),(17, 42, -180215021659456),(16, 12, -252194173615482),(15, 14, -280985583700454),(14, 5, -165025155755331),(13, 16, -41820992806310),(12, 7, -129912412923267),(11, 2, -21080384161646),(10, 9, -161756690009435),(9, 4, -36768131019734),(8, 1, -11317753754610),(7, 5, -147036526105406),(6, 2, -40537528928310),(5, 3, -59322662350812),(4, 1, -19782923965425),(3, 2, -39565847930850),(2, 1, -19788726086639),(1, 1, -19788726086639),(0, 1, -19791627147246)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,16,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def batchB016 : List Choice := [⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R07010

namespace NOTTKernel.R07010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07010
