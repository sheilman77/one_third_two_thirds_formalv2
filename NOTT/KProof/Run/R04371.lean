import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007996375383,[],[[299712005162500000,0,5,6],[24429176250480000,7,4,5],[227998116166300000,4,5,6],[22809807085860000000,1,7],[9995469230000000,1,0],[9995469230000000,1,1],[9995469230000000,1,2],[9995469230000000,1,3],[9995469230000000,1,4],[9995469230000000,1,5],[9995469230000000,1,6]]⟩
def wire : List Int := (([8,2,-20687078723596,25,0,0,0,2287977537045,0,0,1,1,0,2286977990122,0,1,0,999546923,2,1,1,2286977990122,0,1,0,999546923,3,2,1,3059148247474,0,2,2,-1544340514704,1,-1544340514704,5,2,1,2285978443199,0,1,1,1999093846,7,3,1,3058148700551] ++ ([0,2,5,-2316510772056,3,2998640769,9,2,1,2285978443199,0,1,1,1999093846,11,3,1,3058148700551,0,2,9,-2316510772056,3,2998640769,13,3,1,2450961524846,0,2,9,-494949244941,5,-494949244941,15,4,1,3223131782198,0,3,13,-3088681029408,11,-659932326588,7,-659932326588,23,4] ++ [1,7044352875,0,1,7,12204417390704,31,5,1,172027434522,0,2,23,-824915408235,15,15255521738380,35,3,1,3055102535367,0,1,3,12137136321,39,4,1,3054102988444,0,2,35,3998187692,7,16182848428,43,4,1,3054102988444,0,2,35,3998187692,11,16182848428,47,5,1,3219086070091])) ++ ([0,3,43,-824915408235,39,-824915408235,15,20228560535,55,5,1,2998640768,0,2,39,15255521738380,23,20228560535,63,6,1,167981722415,0,3,55,-989898489882,47,18306626086056,31,24274272642,77,4,1,4563960511017,0,1,13,-5454875893059,79,5,1,5336130768369,0,2,77,-3860851286760,15,-7567874879230] ++ ([95,6,1,2285026420693,0,2,79,18306626086056,31,-9680873865401,111,6,1,5332085056262,0,2,79,24274272642,47,-12677993917026,127,7,1,2280980708586,0,3,111,21357730433732,95,28319984749,63,-14790992903197,223,7,1,4045712107,0,1,95,15966864960102,255,8,1,0,0,2,223,32365696856] ++ [127,18247845668688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,223,255],25,255,-20687078723596,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2287977537045,0,12378088095561,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,223,255]⟩] [⟨1,2286977990122,0,12377088548638,[(0, 999546923)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2286977990122,0,13150258352913,[(0, 999546923)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,3059148247474,0,14694598867617,[(2, -1544340514704),(1, -1544340514704)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2285978443199,0,12375089454792,[(1, 1999093846)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3058148700551,0,14691600226848,[(5, -2316510772056),(3, 2998640769)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2285978443199,0,15153018502164,[(1, 1999093846)],[9,11,13,15,31,43,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3058148700551,0,18076716449925,[(9, -2316510772056),(3, 2998640769)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2450961524846,0,15647967747105,[(9, -494949244941),(5, -494949244941)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3223131782198,0,18736648776513,[(13, -3088681029408),(11, -659932326588),(7, -659932326588)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,7044352875,0,2487182836144,[(7, 12204417390704)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,172027434522,0,3481127038133,[(23, -824915408235),(15, 15255521738380)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,3055102535367,0,17726474201681,[(3, 12137136321)],[35,39,43,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3054102988444,0,17722476013989,[(35, 3998187692),(7, 16182848428)],[39,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3054102988444,0,20938563443312,[(35, 3998187692),(11, 16182848428)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3219086070091,0,21763478851547,[(43, -824915408235),(39, -824915408235),(15, 20228560535)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2998640768,0,2466954275609,[(39, 15255521738380),(23, 20228560535)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,167981722415,0,3456852765491,[(55, -989898489882),(47, 18306626086056),(31, 24274272642)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,4563960511017,0,30445005456254,[(13, -5454875893059)],[77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,5336130768369,0,34305856743014,[(77, -3860851286760),(15, -7567874879230)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2285026420693,0,15999230656958,[(79, 18306626086056),(31, -9680873865401)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5332085056262,0,39605576102420,[(79, 24274272642),(47, -12677993917026)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2280980708586,0,18247845668688,[(111, 21357730433732),(95, 28319984749),(63, -14790992903197)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,4045712107,0,32365696856,[(95, 15966864960102)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 32365696856),(127, 18247845668688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 107, 76183609765527),(23, 21, 4263786180469),(22, 86, -1498074583556086),(21, 28, -956063652890374),(20, 21, -331040377981673),(19, 10, -308938392635092),(18, 2, -53267810441654),(17, 37, -262314987089975),(16, 8, -66339339556025),(15, 18, -419164112475234),(14, 5, -111835453145543),(13, 5, -111835453145543),(12, 2, -44436565110112),(11, 11, -98678633687730),(10, 3, -30842180783987),(9, 8, -187405880586078),(8, 2, -42358058655536),(7, 3, -67455432956099),(6, 1, -20684080082827),(5, 3, -67455432956099),(4, 1, -20684080082827),(3, 2, -44460839382754),(2, 1, -20686079176673),(1, 1, -20686079176673),(0, 1, -20687078723596)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩]
def batchB001 : List Choice := [⟨3,46,[]⟩]
def batchB002 : List Choice := [⟨5,56,[]⟩,⟨7,36,[]⟩]
def batchB004 : List Choice := [⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB021 : List Choice := [⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB021)))⟩
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB021)))
end NOTTKernel.R04371

namespace NOTTKernel.R04371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04371
