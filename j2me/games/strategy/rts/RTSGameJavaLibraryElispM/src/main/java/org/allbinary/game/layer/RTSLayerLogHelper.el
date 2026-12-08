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

(defclass RTSLayerLogHelper (JObject)
  ())

(defvar RTSLayerLogHelper.jcell_instance :jnone)
(defun RTSLayerLogHelper.jstatic_instance ()
  (when (eq RTSLayerLogHelper.jcell_instance :jnone) (setq RTSLayerLogHelper.jcell_instance nil) (setq RTSLayerLogHelper.jcell_instance (RTSLayerLogHelper.jnew_0)))
  RTSLayerLogHelper.jcell_instance)
(defun RTSLayerLogHelper.jset_instance (value) (setq RTSLayerLogHelper.jcell_instance value))
(gv-define-simple-setter RTSLayerLogHelper.jstatic_instance RTSLayerLogHelper.jset_instance)

(defun RTSLayerLogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayerLogHelper)))
    (RTSLayerLogHelper.jinit_0 this)
    this))

(defun RTSLayerLogHelper.jinit_0 (this)
  this)

    
(defun RTSLayerLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayerLogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_2) (cl-defgeneric jm_setClosestGeographicMapCellHistory_2 (this p1 p2)))
(cl-defmethod jm_setClosestGeographicMapCellHistory_2 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer l_pathsList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_trackTo_5) (cl-defgeneric jm_trackTo_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_trackTo_5 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer l_nextUnvisitedPathGeographicMapCellPosition l_dx l_dy l_reason)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_turnTo_8) (cl-defgeneric jm_turnTo_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_turnTo_8 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer l_dx l_dy l_angleInfo l_angle l_movementAngle l_evading l_targetAngle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_doneMoving_1) (cl-defgeneric jm_doneMoving_1 (this p1)))
(cl-defmethod jm_doneMoving_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_closeEnough_1) (cl-defgeneric jm_closeEnough_1 (this p1)))
(cl-defmethod jm_closeEnough_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_movingLeft_1) (cl-defgeneric jm_movingLeft_1 (this p1)))
(cl-defmethod jm_movingLeft_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_movingRight_1) (cl-defgeneric jm_movingRight_1 (this p1)))
(cl-defmethod jm_movingRight_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_movingUp_1) (cl-defgeneric jm_movingUp_1 (this p1)))
(cl-defmethod jm_movingUp_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_movingDown_1) (cl-defgeneric jm_movingDown_1 (this p1)))
(cl-defmethod jm_movingDown_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_currentMoveEnded_1) (cl-defgeneric jm_currentMoveEnded_1 (this p1)))
(cl-defmethod jm_currentMoveEnded_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_evade_1) (cl-defgeneric jm_evade_1 (this p1)))
(cl-defmethod jm_evade_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_rotateLeft_1) (cl-defgeneric jm_rotateLeft_1 (this p1)))
(cl-defmethod jm_rotateLeft_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_rotateRight_1) (cl-defgeneric jm_rotateRight_1 (this p1)))
(cl-defmethod jm_rotateRight_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_handle_2) (cl-defgeneric jm_handle_2 (this p1 p2)))
(cl-defmethod jm_handle_2 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer l_movementAngle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_noRotation_1) (cl-defgeneric jm_noRotation_1 (this p1)))
(cl-defmethod jm_noRotation_1 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_notOnPath_4) (cl-defgeneric jm_notOnPath_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_notOnPath_4 ((this RTSLayerLogHelper) l_associatedAdvancedRTSGameLayer l_geographicMapCellHistory l_currentGeographicMapCellPosition l_pathList)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "RTSLayerLogHelper" "org.allbinary.game.layer")

