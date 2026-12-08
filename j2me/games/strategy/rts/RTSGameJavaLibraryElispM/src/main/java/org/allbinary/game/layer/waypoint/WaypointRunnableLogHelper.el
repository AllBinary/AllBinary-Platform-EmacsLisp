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

(defclass WaypointRunnableLogHelper (JObject)
  ())

(defvar WaypointRunnableLogHelper.jcell_instance :jnone)
(defun WaypointRunnableLogHelper.jstatic_instance ()
  (when (eq WaypointRunnableLogHelper.jcell_instance :jnone) (setq WaypointRunnableLogHelper.jcell_instance nil) (setq WaypointRunnableLogHelper.jcell_instance (WaypointRunnableLogHelper.jnew_0)))
  WaypointRunnableLogHelper.jcell_instance)
(defun WaypointRunnableLogHelper.jset_instance (value) (setq WaypointRunnableLogHelper.jcell_instance value))
(gv-define-simple-setter WaypointRunnableLogHelper.jstatic_instance WaypointRunnableLogHelper.jset_instance)

(defun WaypointRunnableLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointRunnableLogHelper)))
    (WaypointRunnableLogHelper.jinit_0 this)
    this))

(defun WaypointRunnableLogHelper.jinit_0 (this)
  this)

    
(defun WaypointRunnableLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointRunnableLogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this WaypointRunnableLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_end_1) (cl-defgeneric jm_end_1 (this p1)))
(cl-defmethod jm_end_1 ((this WaypointRunnableLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "WaypointRunnableLogHelper" "org.allbinary.game.layer.waypoint")

