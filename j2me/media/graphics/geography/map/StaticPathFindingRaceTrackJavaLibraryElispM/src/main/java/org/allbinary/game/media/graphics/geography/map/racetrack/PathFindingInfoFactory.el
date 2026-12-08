;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(defclass PathFindingInfoFactory (BasePathFindingInfoFactory)
  ())

(defvar PathFindingInfoFactory.jcell_instance :jnone)
(defun PathFindingInfoFactory.jstatic_instance ()
  (when (eq PathFindingInfoFactory.jcell_instance :jnone) (setq PathFindingInfoFactory.jcell_instance nil) (setq PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_0)))
  PathFindingInfoFactory.jcell_instance)
(defun PathFindingInfoFactory.jset_instance (value) (setq PathFindingInfoFactory.jcell_instance value))
(gv-define-simple-setter PathFindingInfoFactory.jstatic_instance PathFindingInfoFactory.jset_instance)

    
(defun PathFindingInfoFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathFindingInfoFactory.jstatic_instance)))))

    
(defun PathFindingInfoFactory.jnew_0 ()
  (let ((this (make-instance 'PathFindingInfoFactory)))
    (PathFindingInfoFactory.jinit_0 this)
    this))

(defun PathFindingInfoFactory.jinit_0 (this)
  (JR.superInit "BasePathFindingInfoFactory" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (cl-defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(cl-defmethod jm_getInstancePathFindingInfo_2 ((this PathFindingInfoFactory) l_geographicMapInterface l_graphArray)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_commonStrings l_pathFindingInfo)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (setf l_pathFindingInfo (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactoryBase.jnew_0) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (jm_init_0 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (jm_init_3 this l_geographicMapInterface l_pathFindingInfo l_graphArray)
        (cl-return-from jreturn l_pathFindingInfo)))))
(JR.inheritStatics "PathFindingInfoFactory" "BasePathFindingInfoFactory")


(JR.classPackage "PathFindingInfoFactory" "org.allbinary.game.media.graphics.geography.map.racetrack")

