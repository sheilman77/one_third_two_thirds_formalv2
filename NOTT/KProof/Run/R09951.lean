import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,7,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001778485009,[],[[383528254581400000,0,1,2],[218765650046100000,0,3,4],[225366830289100000,0,4,5],[150118179687100000,0,5,6],[827225614020000000,1,5],[1399964311350000000,1,6],[2540692870000000,1,0],[2540692870000000,1,1],[2540692870000000,1,2],[2540692870000000,1,3],[2540692870000000,1,4]]⟩
def wire : List Int := (([7,7,-5047595174699,19,0,0,0,223989338972,0,0,1,1,0,223735269685,0,1,0,254069287,2,1,0,223735269685,0,1,0,254069287,3,2,1,223481200398,0,2,2,508138574,1,508138574,5,2,1,223481200398,0,1,1,3835790684388,7,3,1,223227131111] ++ [0,2,5,762207861,3,762207861,13,3,1,223227131111,0,1,5,762207861,15,4,1,222973061824,0,2,13,1016277148,7,1016277148,23,4,1,222973061824,0,1,7,2188672777609,31,5,1,222718992537,0,2,23,1270346435,15,1270346435,39,4,1,140504569709,0,1]) ++ ([7,2584558548499,47,5,1,140250500422,0,2,39,1270346435,15,2667281109901,55,5,1,140250500422,0,2,39,2188926846896,23,413612807010,63,6,1,139996431135,0,3,55,1524415722,47,1524415722,31,496335368412,77,4,1,83230699976,0,1,13,2061167521411,79,5,1,82976630689,0,2] ++ [77,1270346435,15,2201163952546,95,6,1,82722561402,0,2,79,1524415722,31,2341160383681,111,6,1,254069287,0,2,79,2750003671303,47,839978586810,127,7,1,0,0,3,111,1778485009,95,579057929814,63,979975017945]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,39,47,55,63,77,79,95,111,127],19,127,-5047595174699,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,223989338972,0,1480121425662,[],[0,1,2,3,5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] [⟨1,223735269685,0,1479867356375,[(0, 254069287)],[1,3,5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,223735269685,0,1479867356375,[(0, 254069287)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,223481200398,0,1479359217801,[(2, 508138574),(1, 508138574)],[3,7,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,223481200398,0,1479359217801,[(1, 3835790684388)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,223227131111,0,1478597009940,[(5, 762207861),(3, 762207861)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,223227131111,0,1478597009940,[(5, 762207861)],[13,15,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,222973061824,0,1477580732792,[(13, 1016277148),(7, 1016277148)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,222973061824,0,1395112240677,[(7, 2188672777609)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,222718992537,0,1476310386357,[(23, 1270346435),(15, 1270346435)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,140504569709,0,843027418254,[(7, 2584558548499)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,140250500422,0,841757071819,[(39, 1270346435),(15, 2667281109901)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,140250500422,0,981499433667,[(39, 2188926846896),(23, 413612807010)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,139996431135,0,979975017945,[(55, 1524415722),(47, 1524415722),(31, 496335368412)],[63,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,83230699976,0,581852691971,[(13, 2061167521411)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,82976630689,0,580582345536,[(77, 1270346435),(15, 2201163952546)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,82722561402,0,579057929814,[(79, 1524415722),(31, 2341160383681)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,254069287,0,1778485009,[(79, 2750003671303),(47, 839978586810)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 1778485009),(95, 579057929814),(63, 979975017945)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,39,47,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(18, 44, 14656787782110),(17, 12, 11390549650965),(16, 12, -3695274415377),(15, 5, -2853347370821),(14, 1, 850379308248),(13, 20, -19608024790254),(12, 6, -478546522192),(11, 7, -5385971442399),(10, 3, -3549254085620),(9, 7, -17237671808933),(8, 3, -4736911398290),(7, 4, -12509652835688),(6, 1, -1210788213163),(5, 3, -11302929731117),(4, 1, -1211550421024),(3, 2, -10093665933676),(2, 1, -5047341105412),(1, 1, -5047341105412),(0, 1, -5047595174699)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,35,39,54,70,73,76,80,84]
def hB000P00000_2 : List Nat := [103,105,112,114,120,123]
def batchB000 : List Choice := [⟨3,131,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,13,[]⟩,⟨7,16,[]⟩,⟨13,10,[8]⟩,⟨15,9,[4]⟩,⟨23,2,[]⟩,⟨31,4,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 3704188713884234698570373830589246672863166912665575025980448416524235342383961078265850362052340324021720662234334383727201993926607652804604858035717339149537861531414670659062461444239177957332823170525085915107334932535342019180316328009804904981403530390298742570835801826056400965750242567392193810437100397919879033750539425977117287074956014495166081741621838005488655675786096594577487011849510808314356604946)] 10 50091704579468209503521548023811)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 12, 380401294216896728283075241458475799015256515563790703291307015167938073752038524024481081476184180210885762594186462415009949044342987835232128508142056505321617725640725232047933854425824992148381011464049483350844708026681938533829565717171005735374769383512641796487754456761838100139134282994834505135035891261448126553379279426938900690929881280823552749827112738488094770055242564091922)] 5 1390186588076055),(Sparse.frame 127 [(281474976710656, 13, 3704188713884234698570373830589246672863166912665575025980448416524235342383961078265850362052340324021720662234334383727201993926607652804604858035717339149537861531414670659062461444239177957332823170525085915107334932535342019180316328009804904981403530390298742570835801826056400965750242567392193810437100397919879033750539425977117287074956014495166081741621838005488655675786096594577487011849510808314356604946)] 8 11942793030612041831856143)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 131 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 35 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09951

namespace NOTTKernel.R09951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,7,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09951
