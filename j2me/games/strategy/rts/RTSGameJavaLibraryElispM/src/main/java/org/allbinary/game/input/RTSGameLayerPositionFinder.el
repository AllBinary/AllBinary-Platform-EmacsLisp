;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass RTSGameLayerPositionFinder (JObject)
  ())

(JR.registerInterfaces (quote RTSGameLayerPositionFinder) (quote (LayerPositionFinderInterface )))

(defvar RTSGameLayerPositionFinder.jcell_instance :jnone)
(defun RTSGameLayerPositionFinder.jstatic_instance ()
  (when (eq RTSGameLayerPositionFinder.jcell_instance :jnone) (setq RTSGameLayerPositionFinder.jcell_instance nil) (setq RTSGameLayerPositionFinder.jcell_instance (RTSGameLayerPositionFinder.jnew_0)))
  RTSGameLayerPositionFinder.jcell_instance)
(defun RTSGameLayerPositionFinder.jset_instance (value) (setq RTSGameLayerPositionFinder.jcell_instance value))
(gv-define-simple-setter RTSGameLayerPositionFinder.jstatic_instance RTSGameLayerPositionFinder.jset_instance)

    
(defun RTSGameLayerPositionFinder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSGameLayerPositionFinder.jstatic_instance)))))

    
(defun RTSGameLayerPositionFinder.jnew_0 ()
  (let ((this (make-instance 'RTSGameLayerPositionFinder)))
    (RTSGameLayerPositionFinder.jinit_0 this)
    this))

(defun RTSGameLayerPositionFinder.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (cl-defgeneric jm_getLayerInterface_1 (this p1)))
(cl-defmethod jm_getLayerInterface_1 ((this RTSGameLayerPositionFinder) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) l_geographicMapCellPosition)))))
(JR.inheritStatics "RTSGameLayerPositionFinder" "LayerPositionFinderInterface")


(JR.classPackage "RTSGameLayerPositionFinder" "org.allbinary.game.input")

