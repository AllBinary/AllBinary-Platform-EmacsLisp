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

(defclass PrimaryWaypointHelper (JObject)
  ((f_waypointLayer :initform nil)))

(defvar PrimaryWaypointHelper.jcell_instance :jnone)
(defun PrimaryWaypointHelper.jstatic_instance ()
  (when (eq PrimaryWaypointHelper.jcell_instance :jnone) (setq PrimaryWaypointHelper.jcell_instance nil) (setq PrimaryWaypointHelper.jcell_instance (PrimaryWaypointHelper.jnew_0)))
  PrimaryWaypointHelper.jcell_instance)
(defun PrimaryWaypointHelper.jset_instance (value) (setq PrimaryWaypointHelper.jcell_instance value))
(gv-define-simple-setter PrimaryWaypointHelper.jstatic_instance PrimaryWaypointHelper.jset_instance)

    
(defun PrimaryWaypointHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimaryWaypointHelper.jstatic_instance)))))

    
(defun PrimaryWaypointHelper.jnew_0 ()
  (let ((this (make-instance 'PrimaryWaypointHelper)))
    (PrimaryWaypointHelper.jinit_0 this)
    this))

(defun PrimaryWaypointHelper.jinit_0 (this)
    (setf (slot-value this 'f_waypointLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getWaypointLayer_0) (cl-defgeneric jm_getWaypointLayer_0 (this)))
(cl-defmethod jm_getWaypointLayer_0 ((this PrimaryWaypointHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointLayer)))))

    
(unless (fboundp 'jm_setWaypointLayer_1) (cl-defgeneric jm_setWaypointLayer_1 (this p1)))
(cl-defmethod jm_setWaypointLayer_1 ((this PrimaryWaypointHelper) l_waypointLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_waypointLayer) l_waypointLayer))))


(JR.classPackage "PrimaryWaypointHelper" "org.allbinary.game.input.form")

