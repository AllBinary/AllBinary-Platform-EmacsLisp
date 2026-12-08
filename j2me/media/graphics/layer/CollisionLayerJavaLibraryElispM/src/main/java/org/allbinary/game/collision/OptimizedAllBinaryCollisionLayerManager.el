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
;;;; package org.allbinary.game.collision

(defclass OptimizedAllBinaryCollisionLayerManager (LayerManager)
  ())

    
(defun OptimizedAllBinaryCollisionLayerManager.jnew_0 ()
  (let ((this (make-instance 'OptimizedAllBinaryCollisionLayerManager)))
    (OptimizedAllBinaryCollisionLayerManager.jinit_0 this)
    this))

(defun OptimizedAllBinaryCollisionLayerManager.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerManager" 1 this (LayerManagerNoDebug.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "OptimizedAllBinaryCollisionLayerManager" "LayerManager")


(JR.classPackage "OptimizedAllBinaryCollisionLayerManager" "org.allbinary.game.collision")

