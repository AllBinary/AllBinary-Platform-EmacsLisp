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
;;;; package org.allbinary.game.ag.vector

(defclass MineVectorData (JObject)
  ())

(defvar MineVectorData.jcell_points :jnone)
(defun MineVectorData.jstatic_points ()
  (when (eq MineVectorData.jcell_points :jnone) (setq MineVectorData.jcell_points nil) (setq MineVectorData.jcell_points (vector (vector (vector 10 5) (vector 2 6) (vector 1000 1000) (vector 2 2) (vector 10 9) (vector 1000 1000) (vector 10 2) (vector 2 9) (vector 1000 1000) (vector 2 5) (vector 10 6) (vector 1000 1000) (vector 7 9) (vector 5 2) (vector 1000 1000) (vector 7 2) (vector 5 9) (vector 1000 1000)))))
  MineVectorData.jcell_points)
(defun MineVectorData.jset_points (value) (setq MineVectorData.jcell_points value))
(gv-define-simple-setter MineVectorData.jstatic_points MineVectorData.jset_points)

    
(defun MineVectorData.jnew_0 ()
  (let ((this (make-instance 'MineVectorData)))
    (MineVectorData.jinit_0 this)
    this))

(defun MineVectorData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "MineVectorData" "org.allbinary.game.ag.vector")

