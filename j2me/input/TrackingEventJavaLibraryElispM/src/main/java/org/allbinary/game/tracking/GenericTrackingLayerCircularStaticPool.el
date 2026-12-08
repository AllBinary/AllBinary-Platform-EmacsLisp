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
;;;; package org.allbinary.game.tracking

(defclass GenericTrackingLayerCircularStaticPool (AllBinaryLayerCircularPool)
  ())

(defvar GenericTrackingLayerCircularStaticPool.jcell_SINGLETON :jnone)
(defun GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON ()
  (when (eq GenericTrackingLayerCircularStaticPool.jcell_SINGLETON :jnone) (setq GenericTrackingLayerCircularStaticPool.jcell_SINGLETON nil) (setq GenericTrackingLayerCircularStaticPool.jcell_SINGLETON (GenericTrackingLayerCircularStaticPool.jnew_0)))
  GenericTrackingLayerCircularStaticPool.jcell_SINGLETON)
(defun GenericTrackingLayerCircularStaticPool.jset_SINGLETON (value) (setq GenericTrackingLayerCircularStaticPool.jcell_SINGLETON value))
(gv-define-simple-setter GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON GenericTrackingLayerCircularStaticPool.jset_SINGLETON)

    
(defun GenericTrackingLayerCircularStaticPool.jnew_0 ()
  (let ((this (make-instance 'GenericTrackingLayerCircularStaticPool)))
    (GenericTrackingLayerCircularStaticPool.jinit_0 this)
    this))

(defun GenericTrackingLayerCircularStaticPool.jinit_0 (this)
  (JR.superInit "AllBinaryLayerCircularPool" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GenericTrackingLayerCircularStaticPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON)))))
(JR.inheritStatics "GenericTrackingLayerCircularStaticPool" "AllBinaryLayerCircularPool")


(JR.classPackage "GenericTrackingLayerCircularStaticPool" "org.allbinary.game.tracking")

