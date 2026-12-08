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
;;;; package org.allbinary.game.ag.layer.pickup.points

(defclass PointsResources (JObject)
  ((f_RESOURCE :initform nil)
   (f_RESOURCE_2 :initform nil)
   (f_RESOURCE_3 :initform nil)
   (f_RESOURCE_4 :initform nil)))

(defvar PointsResources.jcell_SINGLETON :jnone)
(defun PointsResources.jstatic_SINGLETON ()
  (when (eq PointsResources.jcell_SINGLETON :jnone) (setq PointsResources.jcell_SINGLETON nil) (setq PointsResources.jcell_SINGLETON (PointsResources.jnew_0)))
  PointsResources.jcell_SINGLETON)
(defun PointsResources.jset_SINGLETON (value) (setq PointsResources.jcell_SINGLETON value))
(gv-define-simple-setter PointsResources.jstatic_SINGLETON PointsResources.jset_SINGLETON)

    
(defun PointsResources.jnew_0 ()
  (let ((this (make-instance 'PointsResources)))
    (PointsResources.jinit_0 this)
    this))

(defun PointsResources.jinit_0 (this)
    (setf (slot-value this 'f_RESOURCE) "points_drop_20_by_20.png")
    (setf (slot-value this 'f_RESOURCE_2) "points_2_drop_20_by_20.png")
    (setf (slot-value this 'f_RESOURCE_3) "points_3_drop_20_by_20.png")
    (setf (slot-value this 'f_RESOURCE_4) "points_4_drop_20_by_20.png")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PointsResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointsResources.jstatic_SINGLETON)))))


(JR.classPackage "PointsResources" "org.allbinary.game.ag.layer.pickup.points")

