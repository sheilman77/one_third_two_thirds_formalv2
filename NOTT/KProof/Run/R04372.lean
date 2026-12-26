import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043312006680,[],[[49946235224640000,7,4,5],[50107904783710000000,1,7],[54140008350000000,1,0],[54140008350000000,1,1],[54140008350000000,1,2],[54140008350000000,1,3],[54140008350000000,1,4],[54140008350000000,1,5],[54140008350000000,1,6]]⟩
def wire : List Int := (([8,2,-45440173372417,25,0,0,0,5048688484215,0,0,1,1,0,5043274483380,0,1,0,5414000835,2,1,1,5043274483380,0,1,0,5414000835,3,2,1,6279274159054,0,2,2,-2471999351348,1,-2471999351348,5,2,1,5037860482545,0,1,1,10828001670,7,3,1,6273860158219] ++ ([0,2,5,-3707999027022,3,16242002505,9,2,1,5037860482545,0,1,1,10828001670,11,3,1,6273860158219,0,2,9,-3707999027022,3,16242002505,13,3,1,5032446481710,0,2,9,16242002505,5,16242002505,15,4,1,6268446157384,0,3,13,-4943998702696,11,21656003340,7,21656003340,23,4] ++ [1,32408958412,0,1,7,24965804799228,31,5,1,26994957577,0,2,23,27070004175,15,31207255999035,35,3,1,11268483680683,0,1,3,-14967628564887,39,4,1,11263069679848,0,2,35,21656003340,7,-19956838086516,43,4,1,11263069679848,0,2,35,21656003340,11,-19956838086516,47,5,1,11257655679013])) ++ ([0,3,43,27070004175,39,27070004175,15,-24946047608145,55,5,1,5021618480041,0,2,39,31207255999035,23,-24946047608145,63,6,1,5016204479206,0,3,55,32484005010,47,37448707198842,31,-29935257129774,77,4,1,5027032480875,0,1,13,21656003340,79,5,1,6263032156549,0,2,77,-6179998378370,15,27070004175] ++ ([95,6,1,21580956742,0,2,79,37448707198842,31,32484005010,111,6,1,11252241678178,0,2,79,-29935257129774,47,32484005010,127,7,1,5010790478371,0,3,111,43690158398649,95,-34924466651403,63,37898005845,239,7,1,6241451199807,0,1,111,35075533348597,255,8,1,0,0,2,239,49931609598456] ++ [127,40086323826968])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,239,255],25,255,-45440173372417,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5048688484215,0,26495458959461,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,239,255]⟩] [⟨1,5043274483380,0,26490044958626,[(0, 5414000835)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5043274483380,0,27731458635135,[(0, 5414000835)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,6279274159054,0,30203457986483,[(2, -2471999351348),(1, -2471999351348)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5037860482545,0,26479216956956,[(1, 10828001670)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6273860158219,0,30187215983978,[(5, -3707999027022),(3, 16242002505)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5037860482545,0,31473840479419,[(1, 10828001670)],[9,11,13,15,31,43,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6273860158219,0,36423253182950,[(9, -3707999027022),(3, 16242002505)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5032446481710,0,31457598476914,[(9, 16242002505),(5, 16242002505)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6268446157384,0,36401597179610,[(13, -4943998702696),(11, 21656003340),(7, 21656003340)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,32408958412,0,5221411184750,[(7, 24965804799228)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,26994957577,0,5194341180575,[(23, 27070004175),(15, 31207255999035)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,11268483680683,0,71385617840198,[(3, -14967628564887)],[35,39,43,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,11263069679848,0,71363961836858,[(35, 21656003340),(7, -19956838086516)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,11263069679848,0,77599999035830,[(35, 21656003340),(11, -19956838086516)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,11257655679013,0,77572929031655,[(43, 27070004175),(39, 27070004175),(15, -24946047608145)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5021618480041,0,40156705837823,[(39, 31207255999035),(23, -24946047608145)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,5016204479206,0,40124221832813,[(55, 32484005010),(47, 37448707198842),(31, -29935257129774)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,5027032480875,0,36430565996037,[(13, 21656003340)],[77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6263032156549,0,42610564374407,[(77, -6179998378370),(15, 27070004175)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,21580956742,0,5161857175565,[(79, 37448707198842),(31, 32484005010)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,11252241678178,0,83776482225617,[(79, -29935257129774),(47, 32484005010)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5010790478371,0,40086323826968,[(111, 43690158398649),(95, -34924466651403),(63, 37898005845)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,6241451199807,0,49931609598456,[(111, 35075533348597)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 49931609598456),(127, 40086323826968)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 114, 468667089161362),(23, 28, -1060642726645768),(22, 86, -3316199102068886),(21, 28, -2042757660406484),(20, 21, -329146134434707),(19, 10, -493314871247208),(18, 2, -90772066728134),(17, 37, -1435608168926669),(16, 8, -319306352935646),(15, 18, -1250674929951716),(14, 5, -330488940666286),(13, 5, -330488940666286),(12, 2, -125748774575634),(11, 11, -210675659231029),(10, 3, -70015549440100),(9, 8, -390399367795734),(8, 2, -90815378734814),(7, 3, -144912963837784),(6, 1, -45423931369912),(5, 3, -144912963837784),(4, 1, -45423931369912),(3, 2, -95813517445860),(2, 1, -45434759371582),(1, 1, -45434759371582),(0, 1, -45440173372417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def batchB002 : List Choice := [⟨5,68,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,36,[]⟩,⟨11,11,[]⟩]
def batchB006 : List Choice := [⟨13,22,[]⟩,⟨15,10,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R04372

namespace NOTTKernel.R04372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04372
