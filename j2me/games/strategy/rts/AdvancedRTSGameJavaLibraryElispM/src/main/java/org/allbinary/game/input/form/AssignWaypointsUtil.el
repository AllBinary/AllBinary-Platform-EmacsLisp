;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.input.form

(defclass AssignWaypointsUtil (JObject)
  ((f_logUtil :initform nil)
   (f_WAYPOINT_EVENT :initform nil)))

(defvar AssignWaypointsUtil.jcell_instance :jnone)
(defun AssignWaypointsUtil.jstatic_instance ()
  (when (eq AssignWaypointsUtil.jcell_instance :jnone) (setq AssignWaypointsUtil.jcell_instance nil) (setq AssignWaypointsUtil.jcell_instance (AssignWaypointsUtil.jnew_0)))
  AssignWaypointsUtil.jcell_instance)
(defun AssignWaypointsUtil.jset_instance (value) (setq AssignWaypointsUtil.jcell_instance value))
(gv-define-simple-setter AssignWaypointsUtil.jstatic_instance AssignWaypointsUtil.jset_instance)

(defun AssignWaypointsUtil.jnew_0 ()
  (let ((this (make-instance 'AssignWaypointsUtil)))
    (AssignWaypointsUtil.jinit_0 this)
    this))

(defun AssignWaypointsUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_WAYPOINT_EVENT) (RTSLayerEvent.jnew_1 (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
  this)

    
(defun AssignWaypointsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AssignWaypointsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_set_2) (cl-defgeneric jm_set_2 (this p1 p2)))
(cl-defmethod jm_set_2 ((this AssignWaypointsUtil) l_unitLayer l_ownerAdvancedRTSGameLayer)
  (let (l_list l_unitWaypointBehavior l_ownedWaypointLayer l_index l_waypointLayer l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_list (jm_getOwnedWaypointList_0 (jm_getWaypointBehavior_0 l_ownerAdvancedRTSGameLayer)))
            (setf l_unitWaypointBehavior (jm_getWaypointBehavior_0 l_unitLayer))
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_ownedWaypointLayer (jm_get_1 l_list l_index))
                (jm_setRtsLayer_1 (JR.lexicalField this 'f_WAYPOINT_EVENT) l_ownedWaypointLayer)
                (jm_onWaypointEvent_1 l_unitWaypointBehavior (JR.lexicalField this 'f_WAYPOINT_EVENT)))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (setf l_waypointLayer (jm_getWaypointLayer_0 (PrimaryWaypointHelper.jm_getInstance_0)))
            (if (not (eq l_waypointLayer (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
                (progn
                (jm_setRtsLayer_1 (JR.lexicalField this 'f_WAYPOINT_EVENT) l_waypointLayer)
                (jm_onWaypointEvent_1 l_unitWaypointBehavior (JR.lexicalField this 'f_WAYPOINT_EVENT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "set" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AssignWaypointsUtil" "org.allbinary.game.input.form")

