;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(defclass WaypointSelectedLogHelper (WaypointLogHelper)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_stringUtil :initform nil)))

(defvar WaypointSelectedLogHelper.jcell_instanceC :jnone)
(defun WaypointSelectedLogHelper.jstatic_instanceC ()
  (when (eq WaypointSelectedLogHelper.jcell_instanceC :jnone) (setq WaypointSelectedLogHelper.jcell_instanceC nil) (setq WaypointSelectedLogHelper.jcell_instanceC (WaypointSelectedLogHelper.jnew_0)))
  WaypointSelectedLogHelper.jcell_instanceC)
(defun WaypointSelectedLogHelper.jset_instanceC (value) (setq WaypointSelectedLogHelper.jcell_instanceC value))
(gv-define-simple-setter WaypointSelectedLogHelper.jstatic_instanceC WaypointSelectedLogHelper.jset_instanceC)

(defun WaypointSelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointSelectedLogHelper)))
    (WaypointSelectedLogHelper.jinit_0 this)
    this))

(defun WaypointSelectedLogHelper.jinit_0 (this)
  (JR.superInit "WaypointLogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
  this)

    
(defun WaypointSelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointSelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_onWaypointEvent_2) (cl-defgeneric jm_onWaypointEvent_2 (this p1 p2)))
(cl-defmethod jm_onWaypointEvent_2 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " onWaypointEvent: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_advancedRTSGameLayer))
        (if (not (null (jm_getParentLayer_0 l_advancedRTSGameLayer)))
            (progn
            (jm_append_1 l_stringBuffer " With Parent: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getParentLayer_0 l_advancedRTSGameLayer)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "onWaypointEvent"))))

    
(unless (fboundp 'jm_addWaypointFromBuilding_2) (cl-defgeneric jm_addWaypointFromBuilding_2 (this p1 p2)))
(cl-defmethod jm_addWaypointFromBuilding_2 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Adding Waypoint: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_advancedRTSGameLayer))
        (if (not (null (jm_getParentLayer_0 l_advancedRTSGameLayer)))
            (progn
            (jm_append_1 l_stringBuffer " With Parent: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getParentLayer_0 l_advancedRTSGameLayer)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: onWaypointEvent"))))

    
(unless (fboundp 'jm_addWaypointFromBuildingList_3) (cl-defgeneric jm_addWaypointFromBuildingList_3 (this p1 p2 p3)))
(cl-defmethod jm_addWaypointFromBuildingList_3 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer l_list)
  (if (or (and l_list (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_list 'BasicArrayList)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Waypoints: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_list))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: onWaypointEvent")))))

    
(unless (fboundp 'jm_insertWaypoint_4) (cl-defgeneric jm_insertWaypoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_insertWaypoint_4 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_index l_rtsLayer l_waypointName)
  (if (or (and l_rtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_rtsLayer 'CollidableDestroyableDamageableLayer)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer l_waypointName)
        (jm_append_1 l_stringBuffer " Insert: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_rtsLayer))
        (jm_append_1 l_stringBuffer " for Waypoint: ")
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: insertWaypoint")))))

    
(unless (fboundp 'jm_insertWaypointList_5) (cl-defgeneric jm_insertWaypointList_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_insertWaypointList_5 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_index l_rtsLayer l_waypointName l_list)
  (if (or (and l_rtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_rtsLayer 'CollidableDestroyableDamageableLayer))) (and l_list (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_list 'BasicArrayList)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer l_waypointName)
        (jm_append_1 l_stringBuffer " Insert: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_rtsLayer))
        (jm_append_1 l_stringBuffer " Waypoints: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_list))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: insertWaypoint")))))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistoryList_2) (cl-defgeneric jm_setRandomGeographicMapCellHistoryList_2 (this p1 p2)))
(cl-defmethod jm_setRandomGeographicMapCellHistoryList_2 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_pathsList)
  (if (or (and l_pathsList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_pathsList 'BasicArrayList)))) (cl-call-next-method)
  (let (l_size l_stringBuffer)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_pathsList))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_START))
        (jm_appendint_1 l_stringBuffer l_size)
        (jm_append_1 l_stringBuffer " -> ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_pathsList))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: setRandomGeographicMapCellHistory")))))

    
(unless (fboundp 'jm_moveAwayFromBuilding_1) (cl-defgeneric jm_moveAwayFromBuilding_1 (this p1)))
(cl-defmethod jm_moveAwayFromBuilding_1 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " Trying to move away from building")) this "selected: moveAwayFromBuilding"))))

    
(unless (fboundp 'jm_needToMove_2) (cl-defgeneric jm_needToMove_2 (this p1 p2)))
(cl-defmethod jm_needToMove_2 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior)
  (if (or (and l_unitWaypointBehavior (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_unitWaypointBehavior 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) (jm_getMovementLogicAsString_0 l_unitWaypointBehavior))) this "needToMove")))))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistory_1) (cl-defgeneric jm_setRandomGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setRandomGeographicMapCellHistory_1 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " pathsList is null")) this "setRandomGeographicMapCellHistory"))))

    
(unless (fboundp 'jm_setCurrentPathGeographicMapCellPosition_3) (cl-defgeneric jm_setCurrentPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setCurrentPathGeographicMapCellPosition_3 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_existingCurrentPathGeographicMapCellPosition l_currentPathGeographicMapCellPosition)
  (if (or (and l_existingCurrentPathGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_existingCurrentPathGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_currentPathGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_currentPathGeographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (null l_existingCurrentPathGeographicMapCellPosition)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " currentPathGeographicMapCellPosition: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_currentPathGeographicMapCellPosition))) this "setCurrentPathGeographicMapCellPosition")))))))

    
(unless (fboundp 'jm_setNextUnvisitedPathGeographicMapCellPosition_3) (cl-defgeneric jm_setNextUnvisitedPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setNextUnvisitedPathGeographicMapCellPosition_3 ((this WaypointSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_existingNextUnvisitedPathGeographicMapCellPosition l_nextUnvisitedPathGeographicMapCellPosition)
  (if (or (and l_existingNextUnvisitedPathGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_existingNextUnvisitedPathGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_nextUnvisitedPathGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_nextUnvisitedPathGeographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (not (eq l_existingNextUnvisitedPathGeographicMapCellPosition l_nextUnvisitedPathGeographicMapCellPosition))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " nextUnvisitedPathGeographicMapCellPosition: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_nextUnvisitedPathGeographicMapCellPosition))) this "setNextUnvisitedPathGeographicMapCellPosition")))))))
(JR.inheritStatics "WaypointSelectedLogHelper" "WaypointLogHelper")


(JR.classPackage "WaypointSelectedLogHelper" "org.allbinary.game.layer.waypoint")

