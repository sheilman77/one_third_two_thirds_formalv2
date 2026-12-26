import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016682025048,[],[[30008578775600000,7,4,5],[349957106122000000,4,5,6],[67776480038000000000,5,3,6],[34338798343130000000,1,7],[20852531310000000,1,0],[20852531310000000,1,1],[20852531310000000,1,2],[20852531310000000,1,3],[20852531310000000,1,4],[20852531310000000,1,5],[20852531310000000,1,6]]⟩
def wire : List Int := (([8,2,-29858634969044,27,0,0,0,3448476606227,0,0,1,1,0,3514167833134,0,1,0,-65691226907,2,1,1,3446391353096,0,1,0,2085253131,3,2,1,4512714578728,0,2,2,-2132646451264,1,-1997093491188,5,2,1,3512082580003,0,1,1,4170506262,7,3,1,4510629325597] ++ ([0,2,5,-2995640236782,3,6255759393,9,2,1,3376529619927,0,1,1,275276426414,11,3,1,4375076365521,0,2,9,-2995640236782,3,412914639621,13,3,1,3629213140053,0,2,9,-758050560378,5,-351391680150,15,4,1,4627759885647,0,3,13,-3994186982376,11,-1010734080504,7,-468522240200,23,4] ++ [1,761822969439,0,1,7,14995225424632,31,5,1,878953529489,0,2,23,-585652800250,15,18744031780790,35,3,1,3757147368681,0,1,3,2266701630141,39,4,1,3755062115550,0,2,35,8341012524,7,3022268840188,43,4,1,3619509155474,0,2,35,550552852828,11,3022268840188,47,5,1,3872192675600])) ++ ([0,3,43,-1263417600630,39,-585652800250,15,3777836050235,55,5,1,6255759392,0,2,39,18744031780790,23,3777836050235,63,6,1,123386319442,0,3,55,-702783360300,47,22492838136948,31,4533403260282,77,4,1,6939706654924,0,1,13,-13241974059484,79,5,1,7938253400518,0,2,77,-4992733727970,15,-16552467574355] ++ ([95,6,1,4189447044360,0,2,79,22492838136948,31,-19862961089226,111,6,1,7182686190471,0,2,79,4533403260282,47,-19862961089226,127,7,1,3433879834313,0,3,111,26241644493106,95,5288970470329,63,-23173454604097,207,6,1,4504373566205,0,1,79,20603279005878,223,7,1,755567210047,0,2,207,26241644493106] ++ [95,24037158840191,239,7,1,3748806356158,0,2,207,5288970470329,111,24037158840191,255,8,1,0,0,3,239,29990450849264,223,6044537680376,127,27471038674504])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,207,223,239,255],27,255,-29858634969044,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3448476606227,0,19310701227547,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3514167833134,0,19376392454454,[(0, -65691226907)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,207,223,239,255]⟩] [⟨2,3446391353096,0,20241471493103,[(0, 2085253131)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4512714578728,0,22374117944367,[(2, -2132646451264),(1, -1997093491188)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3512082580003,0,19372221948192,[(1, 4170506262)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4510629325597,0,22367862184974,[(5, -2995640236782),(3, 6255759393)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3376529619927,0,22822781568725,[(1, 275276426414)],[9,11,13,15,31,43,47,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4375076365521,0,26564285030975,[(9, -2995640236782),(3, 412914639621)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3629213140053,0,23580832129103,[(9, -758050560378),(5, -351391680150)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4627759885647,0,27575019111479,[(13, -3994186982376),(11, -1010734080504),(7, -468522240200)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,761822969439,0,7372636760342,[(7, 14995225424632)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,878953529489,0,8830987330689,[(23, -585652800250),(15, 18744031780790)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3757147368681,0,22347173503421,[(3, 2266701630141)],[35,39,43,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,3755062115550,0,22338832490897,[(35, 8341012524),(7, 3022268840188)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3619509155474,0,25527004606725,[(35, 550552852828),(11, 3022268840188)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3872192675600,0,26790422207355,[(43, -1263417600630),(39, -585652800250),(15, 3777836050235)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6255759392,0,3594800710107,[(39, 18744031780790),(23, 3777836050235)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,123386319442,0,4297584070407,[(55, -702783360300),(47, 22492838136948),(31, 4533403260282)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,6939706654924,0,47581800929545,[(13, -13241974059484)],[77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,7938253400518,0,52574534657515,[(77, -4992733727970),(15, -16552467574355)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4189447044360,0,30081696520567,[(79, 22492838136948),(31, -19862961089226)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7182686190471,0,53712683167610,[(79, 4533403260282),(47, -19862961089226)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3433879834313,0,27471038674504,[(111, 26241644493106),(95, 5288970470329),(63, -23173454604097)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4504373566205,0,32286182173482,[(79, 20603279005878)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,755567210047,0,6044537680376,[(207, 26241644493106),(95, 24037158840191)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3748806356158,0,29990450849264,[(207, 5288970470329),(111, 24037158840191)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 29990450849264),(223, 6044537680376),(127, 27471038674504)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(26, 155, 237552591724763),(25, 38, -907385499727020),(24, 31, -180047658269730),(23, 10, -289183181280734),(22, 86, -2364541376649519),(21, 28, -1344132470674924),(20, 21, -658061257564067),(19, 10, -495215971339514),(18, 2, -87162595818722),(17, 37, -350764253742816),(16, 8, -93882181243873),(15, 18, -536717232332162),(14, 5, -144938776949207),(13, 5, -147107624310423),(12, 2, -59377212594034),(11, 11, -169281095612547),(10, 3, -51828223988105),(9, 8, -265648167470012),(8, 2, -60678647699754),(7, 3, -95729476581393),(6, 1, -29649049769537),(5, 3, -96813900262001),(4, 1, -29920155689689),(3, 2, -63910615854316),(2, 1, -29856549715913),(1, 1, -29924326195951),(0, 1, -29858634969044)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,46,[]⟩,⟨3,36,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,28,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R04370

namespace NOTTKernel.R04370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04370
