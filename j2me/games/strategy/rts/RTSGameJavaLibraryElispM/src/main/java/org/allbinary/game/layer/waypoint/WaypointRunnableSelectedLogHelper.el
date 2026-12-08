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

(defclass WaypointRunnableSelectedLogHelper (WaypointRunnableLogHelper)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar WaypointRunnableSelectedLogHelper.jcell_instanceC :jnone)
(defun WaypointRunnableSelectedLogHelper.jstatic_instanceC ()
  (when (eq WaypointRunnableSelectedLogHelper.jcell_instanceC :jnone) (setq WaypointRunnableSelectedLogHelper.jcell_instanceC nil) (setq WaypointRunnableSelectedLogHelper.jcell_instanceC (WaypointRunnableSelectedLogHelper.jnew_0)))
  WaypointRunnableSelectedLogHelper.jcell_instanceC)
(defun WaypointRunnableSelectedLogHelper.jset_instanceC (value) (setq WaypointRunnableSelectedLogHelper.jcell_instanceC value))
(gv-define-simple-setter WaypointRunnableSelectedLogHelper.jstatic_instanceC WaypointRunnableSelectedLogHelper.jset_instanceC)

(defun WaypointRunnableSelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointRunnableSelectedLogHelper)))
    (WaypointRunnableSelectedLogHelper.jinit_0 this)
    this))

(defun WaypointRunnableSelectedLogHelper.jinit_0 (this)
  (JR.superInit "WaypointRunnableLogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun WaypointRunnableSelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointRunnableSelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this WaypointRunnableSelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))

    
(unless (fboundp 'jm_end_1) (cl-defgeneric jm_end_1 (this p1)))
(cl-defmethod jm_end_1 ((this WaypointRunnableSelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))
(JR.inheritStatics "WaypointRunnableSelectedLogHelper" "WaypointRunnableLogHelper")


(JR.classPackage "WaypointRunnableSelectedLogHelper" "org.allbinary.game.layer.waypoint")

