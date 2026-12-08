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
;;;; package org.allbinary.game.input.form

(defclass NullRTSGameLayerPositionFinder (JObject)
  ())

(JR.registerInterfaces (quote NullRTSGameLayerPositionFinder) (quote (LayerPositionFinderInterface )))

(defvar NullRTSGameLayerPositionFinder.jcell_instance :jnone)
(defun NullRTSGameLayerPositionFinder.jstatic_instance ()
  (when (eq NullRTSGameLayerPositionFinder.jcell_instance :jnone) (setq NullRTSGameLayerPositionFinder.jcell_instance nil) (setq NullRTSGameLayerPositionFinder.jcell_instance (NullRTSGameLayerPositionFinder.jnew_0)))
  NullRTSGameLayerPositionFinder.jcell_instance)
(defun NullRTSGameLayerPositionFinder.jset_instance (value) (setq NullRTSGameLayerPositionFinder.jcell_instance value))
(gv-define-simple-setter NullRTSGameLayerPositionFinder.jstatic_instance NullRTSGameLayerPositionFinder.jset_instance)

    
(defun NullRTSGameLayerPositionFinder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRTSGameLayerPositionFinder.jstatic_instance)))))

    
(defun NullRTSGameLayerPositionFinder.jnew_0 ()
  (let ((this (make-instance 'NullRTSGameLayerPositionFinder)))
    (NullRTSGameLayerPositionFinder.jinit_0 this)
    this))

(defun NullRTSGameLayerPositionFinder.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (cl-defgeneric jm_getLayerInterface_1 (this p1)))
(cl-defmethod jm_getLayerInterface_1 ((this NullRTSGameLayerPositionFinder) l_geographicMapCellPosition)
  (let (l_layerInterface)
    (cl-block jreturn
        (setf l_layerInterface (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) l_geographicMapCellPosition))
        (cl-return-from jreturn l_layerInterface))))
(JR.inheritStatics "NullRTSGameLayerPositionFinder" "LayerPositionFinderInterface")


(JR.classPackage "NullRTSGameLayerPositionFinder" "org.allbinary.game.input.form")

