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
;;;; package org.allbinary.layer

(defclass SingleLayerLayerManager (LayerManager)
  ())

    
(defun SingleLayerLayerManager.jnew_0 ()
  (let ((this (make-instance 'SingleLayerLayerManager)))
    (SingleLayerLayerManager.jinit_0 this)
    this))

(defun SingleLayerLayerManager.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerManager" 1 this (LayerManagerNoDebug.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "SingleLayerLayerManager" "LayerManager")


(JR.classPackage "SingleLayerLayerManager" "org.allbinary.layer")

