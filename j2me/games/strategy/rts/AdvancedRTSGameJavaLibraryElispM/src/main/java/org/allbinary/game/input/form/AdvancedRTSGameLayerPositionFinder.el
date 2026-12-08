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

(defclass AdvancedRTSGameLayerPositionFinder (JObject)
  ())

(JR.registerInterfaces (quote AdvancedRTSGameLayerPositionFinder) (quote (LayerPositionFinderInterface )))

(defvar AdvancedRTSGameLayerPositionFinder.jcell_instance :jnone)
(defun AdvancedRTSGameLayerPositionFinder.jstatic_instance ()
  (when (eq AdvancedRTSGameLayerPositionFinder.jcell_instance :jnone) (setq AdvancedRTSGameLayerPositionFinder.jcell_instance nil) (setq AdvancedRTSGameLayerPositionFinder.jcell_instance (AdvancedRTSGameLayerPositionFinder.jnew_0)))
  AdvancedRTSGameLayerPositionFinder.jcell_instance)
(defun AdvancedRTSGameLayerPositionFinder.jset_instance (value) (setq AdvancedRTSGameLayerPositionFinder.jcell_instance value))
(gv-define-simple-setter AdvancedRTSGameLayerPositionFinder.jstatic_instance AdvancedRTSGameLayerPositionFinder.jset_instance)

    
(defun AdvancedRTSGameLayerPositionFinder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvancedRTSGameLayerPositionFinder.jstatic_instance)))))

    
(defun AdvancedRTSGameLayerPositionFinder.jnew_0 ()
  (let ((this (make-instance 'AdvancedRTSGameLayerPositionFinder)))
    (AdvancedRTSGameLayerPositionFinder.jinit_0 this)
    this))

(defun AdvancedRTSGameLayerPositionFinder.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (cl-defgeneric jm_getLayerInterface_1 (this p1)))
(cl-defmethod jm_getLayerInterface_1 ((this AdvancedRTSGameLayerPositionFinder) l_geographicMapCellPosition)
  (let (l_layerInterface)
    (cl-block jreturn
        (setf l_layerInterface (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) l_geographicMapCellPosition))
        (if (eq l_layerInterface (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
            (progn
            (setf l_layerInterface (jm_getLayerInterface_1 (WaypointCellPositionHistory.jm_getInstance_0) l_geographicMapCellPosition))))
        (cl-return-from jreturn l_layerInterface))))
(JR.inheritStatics "AdvancedRTSGameLayerPositionFinder" "LayerPositionFinderInterface")


(JR.classPackage "AdvancedRTSGameLayerPositionFinder" "org.allbinary.game.input.form")

