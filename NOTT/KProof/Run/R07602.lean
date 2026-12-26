import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005697612040,[],[[254691219960100000,0,6,7],[92157030271800000,2,1,2],[56222998858900000,4,4,5],[16492556721350000,7,5,6],[15553209288030000,7,6,7],[92157030271800000000,25,7,20,173],[7122015050000000,1,0],[7122015050000000,1,1],[7122015050000000,1,2],[7122015050000000,1,3],[7122015050000000,1,4],[7122015050000000,1,5],[7122015050000000,1,6],[7122015050000000,1,7]]⟩
def wire : List Int := (([8,1,-13991186164551,27,0,0,0,1848838217472,0,0,1,1,1,1848126015967,0,1,0,712201505,2,1,1,4985410531,0,1,0,1843852806941,3,2,1,390848225880,0,2,2,-771725630698,1,2914555580174,5,2,1,3731484763068,0,1,1,-3766717494202,7,3,1,2274206972981] ++ ([0,2,5,4371833370261,3,-5650076241303,15,4,1,2724347611956,0,1,7,-1800562555900,21,3,1,3127612229805,0,1,5,1811617599789,23,4,1,1670334439718,0,2,21,5829111160348,7,2415490133052,31,5,1,2120475078693,0,2,23,-2250703194875,15,3019362666315,47,5,1,1185756886427,0,1] ++ [15,7692953627645,63,6,1,581884353164,0,2,47,3623235199578,31,9231544353174,79,5,1,2430995136930,0,1,15,1466762375130,95,6,1,1827122603667,0,2,79,3623235199578,31,1760114850156,111,6,1,892404411401,0,2,79,9231544353174,47,1760114850156,127,7,1,288531878138,0,3,111,4227107732841])) ++ ([95,10770135078703,63,2053467325182,131,3,1,102316347742,0,1,3,3412507834015,135,4,1,1985675094843,0,2,131,-7533434988404,7,3701039712153,143,5,1,2435815733818,0,2,135,-2250703194875,15,3989571590291,151,5,1,1381802561580,0,2,135,3019362666315,23,3989571590291,159,6,1,1831943200555,0,3] ++ ([151,-2700843833850,143,3623235199578,31,4278103468429,175,6,1,897225008289,0,2,143,9231544353174,47,4278103468429,191,7,1,293352475026,0,3,175,4227107732841,159,10770135078703,63,4566635346567,207,6,1,2142463258792,0,2,143,1760114850156,79,1731191268828,223,7,1,1538590725529,0,3,207,4227107732841,159,2053467325182] ++ [95,2019723146966,239,7,1,603872533263,0,3,207,10770135078703,175,2053467325182,111,2019723146966,255,8,1,0,0,4,239,4830980266104,223,12308725804232,191,2346819800208,127,2308255025104])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255],27,255,-13991186164551,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1848838217472,0,9180104576577,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1848126015967,0,11022532980508,[(0, 712201505)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] [⟨2,4985410531,0,7336251769636,[(0, 1843852806941)],[2,3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,390848225880,0,8107977400334,[(2, -771725630698),(1, 2914555580174)],[3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3731484763068,0,18129887011898,[(1, -3766717494202)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2274206972981,0,13758053641637,[(5, 4371833370261),(3, -5650076241303)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,2724347611956,0,15677911177509,[(7, -1800562555900)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,3127612229805,0,17171674668933,[(5, 1811617599789)],[21,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1670334439718,0,11342563508585,[(21, 5829111160348),(7, 2415490133052)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,2120475078693,0,13593266703460,[(23, -2250703194875),(15, 3019362666315)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1185756886427,0,7984957549864,[(15, 7692953627645)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,581884353164,0,4361722350286,[(47, 3623235199578),(31, 9231544353174)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2430995136930,0,15766907111119,[(15, 1466762375130)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1827122603667,0,13078390103807,[(79, 3623235199578),(31, 1760114850156)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,892404411401,0,6535362757945,[(79, 9231544353174),(47, 1760114850156)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,288531878138,0,2308255025104,[(111, 4227107732841),(95, 10770135078703),(63, 2053467325182)],[127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,102316347742,0,5902038722972,[(3, 3412507834015)],[131,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1985675094843,0,13435473711376,[(131, -7533434988404),(7, 3701039712153)],[135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,2435815733818,0,15805471886223,[(135, -2250703194875),(15, 3989571590291)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,1381802561580,0,10416111045061,[(135, 3019362666315),(23, 3989571590291)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1831943200555,0,13116954878911,[(151, -2700843833850),(143, 3623235199578),(31, 4278103468429)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,897225008289,0,6573927533049,[(143, 9231544353174),(47, 4278103468429)],[175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,293352475026,0,2346819800208,[(175, 4227107732841),(159, 10770135078703),(63, 4566635346567)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2142463258792,0,15601115344807,[(143, 1760114850156),(79, 1731191268828)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1538590725529,0,12308725804232,[(207, 4227107732841),(159, 2053467325182),(95, 2019723146966)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,603872533263,0,4830980266104,[(207, 10770135078703),(175, 2053467325182),(111, 2019723146966)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 4830980266104),(223, 12308725804232),(191, 2346819800208),(127, 2308255025104)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(26, 144, 135387294838961),(25, 28, -115618660236804),(24, 45, -454121827980619),(23, 11, -153588573171598),(22, 45, -62383353240942),(21, 11, -67497826791106),(20, 24, -284443127583287),(19, 9, -90309581030261),(18, 8, -123181177296247),(17, 5, -69814200484272),(16, 2, -17169961703150),(15, 26, -87270494006090),(14, 6, -47710225598631),(13, 10, -132068759561013),(12, 3, -49681888483083),(11, 10, -61090179282342),(10, 3, -31003314725538),(9, 7, -105577380627756),(8, 4, -51550480238728),(7, 1, -15945573857459),(6, 3, -54082175608473),(5, 3, -48680487940773),(4, 1, -17757191457248),(3, 2, -23994977371180),(2, 1, -12147333357610),(1, 1, -13990473963046),(0, 1, -13991186164551)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,24,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,6,[4,5]⟩,⟨63,5,[2,3,4]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,4,[2,3]⟩]
def batchB014 : List Choice := [⟨127,3,[1,2]⟩,⟨131,1,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R07602

namespace NOTTKernel.R07602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07602
