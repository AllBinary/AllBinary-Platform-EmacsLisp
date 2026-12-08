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
;;;; package org.allbinary.game.layer

(defclass RTSLayerSelectedLogHelper (RTSLayerLogHelper)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_positionStrings :initform nil)
   (f_TRACKTO_TURNTO :initform nil)))

(defvar RTSLayerSelectedLogHelper.jcell_instanceC :jnone)
(defun RTSLayerSelectedLogHelper.jstatic_instanceC ()
  (when (eq RTSLayerSelectedLogHelper.jcell_instanceC :jnone) (setq RTSLayerSelectedLogHelper.jcell_instanceC nil) (setq RTSLayerSelectedLogHelper.jcell_instanceC (RTSLayerSelectedLogHelper.jnew_0)))
  RTSLayerSelectedLogHelper.jcell_instanceC)
(defun RTSLayerSelectedLogHelper.jset_instanceC (value) (setq RTSLayerSelectedLogHelper.jcell_instanceC value))
(gv-define-simple-setter RTSLayerSelectedLogHelper.jstatic_instanceC RTSLayerSelectedLogHelper.jset_instanceC)

(defun RTSLayerSelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayerSelectedLogHelper)))
    (RTSLayerSelectedLogHelper.jinit_0 this)
    this))

(defun RTSLayerSelectedLogHelper.jinit_0 (this)
  (JR.superInit "RTSLayerLogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_positionStrings) (PositionStrings.jm_getInstance_0))
    (setf (slot-value this 'f_TRACKTO_TURNTO) "trackTo:turnTo")
  this)

    
(defun RTSLayerSelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayerSelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_2) (cl-defgeneric jm_setClosestGeographicMapCellHistory_2 (this p1 p2)))
(cl-defmethod jm_setClosestGeographicMapCellHistory_2 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_pathsList)
  (if (or (and l_pathsList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_pathsList 'BasicArrayList)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_START))
        (jm_appendint_1 l_stringBuffer (jm_size_0 l_pathsList))
        (jm_append_1 l_stringBuffer " -> ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_pathsList))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: setClosestGeographicMapCellHistory")))))

    
(unless (fboundp 'jm_trackTo_5) (cl-defgeneric jm_trackTo_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_trackTo_5 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_nextUnvisitedPathGeographicMapCellPosition l_dx l_dy l_reason)
  (if (or (and l_nextUnvisitedPathGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_nextUnvisitedPathGeographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_nextUnvisitedPathGeographicMapCellPosition))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 l_stringBuffer l_dx)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 l_stringBuffer l_dy)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer l_reason)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: trackTo")))))

    
(unless (fboundp 'jm_turnTo_8) (cl-defgeneric jm_turnTo_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_turnTo_8 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_dx l_dy l_angleInfo l_angle l_movementAngle l_evading l_targetAngle)
  (if (or (and l_angleInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'AngleInfo) (not (JR.instanceOf l_angleInfo 'AngleInfo))) (and l_movementAngle (with-no-warnings (cl-next-method-p)) (cl-find-class 'NamedAngle) (not (JR.instanceOf l_movementAngle 'NamedAngle)))) (cl-call-next-method)
  (let (l_stringBuffer l_angleIncrement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " steering - ")
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 l_stringBuffer l_dx)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 l_stringBuffer l_dy)
        (jm_append_1 l_stringBuffer " angle: ")
        (jm_appendint_1 l_stringBuffer l_angle)
        (jm_append_1 l_stringBuffer " movementAngle: ")
        (jm_append_1 l_stringBuffer (slot-value l_movementAngle 'f_name))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_FORWARD_SLASH))
        (jm_appendshort_1 l_stringBuffer (jm_getValue_0 l_movementAngle))
        (if (not (null l_angleInfo))
            (progn
            (setf l_angleIncrement (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 l_angleInfo)))
            (jm_append_1 l_stringBuffer " angleIncrement: ")
            (jm_appendshort_1 l_stringBuffer l_angleIncrement)))
        (jm_append_1 l_stringBuffer " Evading: ")
        (jm_appendboolean_1 l_stringBuffer l_evading)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_TRACKTO_TURNTO))))))

    
(unless (fboundp 'jm_doneMoving_1) (cl-defgeneric jm_doneMoving_1 (this p1)))
(cl-defmethod jm_doneMoving_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - done moving 0,0")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_closeEnough_1) (cl-defgeneric jm_closeEnough_1 (this p1)))
(cl-defmethod jm_closeEnough_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - close enough")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingLeft_1) (cl-defgeneric jm_movingLeft_1 (this p1)))
(cl-defmethod jm_movingLeft_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - allow movingLeft")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingRight_1) (cl-defgeneric jm_movingRight_1 (this p1)))
(cl-defmethod jm_movingRight_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - allow movingRight")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingUp_1) (cl-defgeneric jm_movingUp_1 (this p1)))
(cl-defmethod jm_movingUp_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - allow movingUp")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingDown_1) (cl-defgeneric jm_movingDown_1 (this p1)))
(cl-defmethod jm_movingDown_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - allow movingDown")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_currentMoveEnded_1) (cl-defgeneric jm_currentMoveEnded_1 (this p1)))
(cl-defmethod jm_currentMoveEnded_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - correct angle, but movement not needed for current deltas so reseting movement angle")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_evade_1) (cl-defgeneric jm_evade_1 (this p1)))
(cl-defmethod jm_evade_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - evade")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_rotateLeft_1) (cl-defgeneric jm_rotateLeft_1 (this p1)))
(cl-defmethod jm_rotateLeft_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - rotating left")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_rotateRight_1) (cl-defgeneric jm_rotateRight_1 (this p1)))
(cl-defmethod jm_rotateRight_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - rotating right")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_handle_2) (cl-defgeneric jm_handle_2 (this p1 p2)))
(cl-defmethod jm_handle_2 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_movementAngle)
  (if (or (and l_movementAngle (with-no-warnings (cl-next-method-p)) (cl-find-class 'NamedAngle) (not (JR.instanceOf l_movementAngle 'NamedAngle)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendshort_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - movementAngle: ") (slot-value l_movementAngle 'f_name)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_FORWARD_SLASH)) (jm_getValue_0 l_movementAngle))) this (JR.lexicalField this 'f_TRACKTO_TURNTO))))))

    
(unless (fboundp 'jm_noRotation_1) (cl-defgeneric jm_noRotation_1 (this p1)))
(cl-defmethod jm_noRotation_1 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " steering - Do not rotate")) this (JR.lexicalField this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_notOnPath_4) (cl-defgeneric jm_notOnPath_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_notOnPath_4 ((this RTSLayerSelectedLogHelper) l_associatedAdvancedRTSGameLayer l_geographicMapCellHistory l_currentGeographicMapCellPosition l_pathList)
  (if (or (and l_geographicMapCellHistory (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellHistory) (not (JR.instanceOf l_geographicMapCellHistory 'GeographicMapCellHistory))) (and l_currentGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_currentGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_pathList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_pathList 'BasicArrayList)))) (cl-call-next-method)
  (let (l_stringUtil)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_getTotalVisited_0 l_geographicMapCellHistory)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_toString_1 l_stringUtil l_currentGeographicMapCellPosition)) " - trying to move but not on path: ") (jm_toString_1 l_stringUtil l_pathList))) this "turnTo")))))
(JR.inheritStatics "RTSLayerSelectedLogHelper" "RTSLayerLogHelper")


(JR.classPackage "RTSLayerSelectedLogHelper" "org.allbinary.game.layer")

