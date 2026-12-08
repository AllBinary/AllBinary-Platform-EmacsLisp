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
;;;; package org.allbinary.game.input

(defclass OptimizedGameInputLayerManager (LayerManager)
  ())

    
(defun OptimizedGameInputLayerManager.jnew_0 ()
  (let ((this (make-instance 'OptimizedGameInputLayerManager)))
    (OptimizedGameInputLayerManager.jinit_0 this)
    this))

(defun OptimizedGameInputLayerManager.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerManager" 1 this (LayerManagerNoDebug.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "OptimizedGameInputLayerManager" "LayerManager")


(JR.classPackage "OptimizedGameInputLayerManager" "org.allbinary.game.input")

